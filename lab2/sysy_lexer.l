%{
/* 头部代码区域，可以定义符号表等 */
#include <stdio.h>
#include <string.h>

int sym_id = 0; // 符号表计数器

/* 简单符号表结构 */
struct Symbol {
    char name[100];
    int id;
} symtab[1000];

int lookup(char *s) {
    for (int i = 0; i < sym_id; i++) {
        if (strcmp(symtab[i].name, s) == 0)
            return symtab[i].id;
    }
    strcpy(symtab[sym_id].name, s);
    symtab[sym_id].id = sym_id;
    return sym_id++;
}
%}

%%
/* 空白和注释 */
[ \t\n\r]+               { /* 忽略空白 */ }
"//".*                   { /* 忽略单行注释 */ }
"/*"([^*]|\*+[^*/])*\*+"/"  { /* 忽略多行注释 */ }

/* 关键字 */
"int"                    { printf("INT\t\tint\n"); }
"void"                   { printf("VOID\t\tvoid\n"); }
"if"                     { printf("IF\t\tif\n"); }
"else"                   { printf("ELSE\t\telse\n"); }
"while"                  { printf("WHILE\t\twhile\n"); }
"break"                  { printf("BREAK\t\tbreak\n"); }
"continue"               { printf("CONTINUE\tcontinue\n"); }
"return"                 { printf("RETURN\treturn\n"); }
"const"                  { printf("CONST\tconst\n"); }

/* 标识符 */
[a-zA-Z_][a-zA-Z0-9_]*   { printf("ID\t\t%s\t%d\n", yytext, lookup(yytext)); }

/* 常数 */
0[xX][0-9a-fA-F]+        { printf("NUMBER\t%s\t%d\n", yytext, (int)strtol(yytext, NULL, 16)); }
0[0-7]*                  { printf("NUMBER\t%s\t%d\n", yytext, (int)strtol(yytext, NULL, 8)); }
[1-9][0-9]*              { printf("NUMBER\t%s\t%d\n", yytext, atoi(yytext)); }

/* 运算符 */
"=="                     { printf("EQ\t\t==\n"); }
"!="                     { printf("NE\t\t!=\n"); }
"<="                     { printf("LE\t\t<=\n"); }
">="                     { printf("GE\t\t>=\n"); }
"="                      { printf("ASSIGN\t=\n"); }
"<"                      { printf("LT\t\t<\n"); }
">"                      { printf("GT\t\t>\n"); }
"+"                      { printf("PLUS\t+\n"); }
"-"                      { printf("MINUS\t-\n"); }
"*"                      { printf("MULT\t*\n"); }
"/"                      { printf("DIV\t/\n"); }
"%"                      { printf("MOD\t%%\n"); }

/* 界符 */
"("                      { printf("LPAREN\t(\n"); }
")"                      { printf("RPAREN\t)\n"); }
"{"                      { printf("LBRACE\t{\n"); }
"}"                      { printf("RBRACE\t}\n"); }
";"                      { printf("SEMICOLON\t;\n"); }
","                      { printf("COMMA\t,\n"); }

/* 其他非法字符 */
.                        { printf("ERROR\t\t%s\n", yytext); }

%%

int main() {
    yylex();
    return 0;
}
