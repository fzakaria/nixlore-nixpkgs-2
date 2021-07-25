From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package quine relay
Date: Sun, 25 Jul 2021 16:29:11 +0000
Message-ID: <131492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131492
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
This is a Ruby program that generates a Rust program that generates a Scala program that generates ...(through 128 languages in total)... REXX program that generates the original Ruby code again.

**Metadata**

* homepage URL: https://github.com/mame/quine-relay
* source URL: https://github.com/mame/quine-relay
* license: mit
* platforms: unix

## State of dependencies in Nixpkgs

Indicators:
- `y` - done (yes)
- `o` - ours is outdated
- `n` - ours is newer
- `b` - broken
- ` ` - missing

| Status | No. | language                   | ubuntu package                    | version                                | nixpkgs version        |
|--------|-----|----------------------------|-----------------------------------|----------------------------------------|------------------------|
| n      | 1   | Ruby                       | ruby                              | 1:3.2~ubuntu1                          | 3.3.8                  |
| n      | 2   | Rust                       | rustc                             | 1.75.0+dfsg0ubuntu1-0ubuntu7           | 1.86.0                 |
| n      | 3   | Scala                      | scala                             | 2.11.12-5                              | 3.3.5                  |
| n      | 4   | Scheme                     | guile-3.0                         | 3.0.9-1build2                          | 3.0.10                 |
| o      | 5   | Scilab                     | scilab-cli                        | 2024.0.0+dfsg-5build3                  | 6.1.1                  |
| n      | 6   | sed                        | sed                               | 4.9-2build1                            | (core package)         |
| y      | 7   | SPL                        | *N/A*                             |                                        | 0.4.3                  |
| n      | 8   | S-Lang                     | slsh                              | 2.3.3-3build2                          |                        |
|        | 9   | Squirrel                   | squirrel3                         | (not in Ubuntu 24.04)                  |                        |
| n      | 10  | Standard ML                | polyml, libpolyml-dev             | 5.7.1-5build1                          | 5.9.1                  |
|        | 11  | Subleq                     | *N/A*                             |                                        |                        |
| y      | 12  | SurgeScript                | surgescript                       | 0.5.4.4-1.1                            |                        |
| n      | 13  | Tcl                        | tcl                               | 8.6.14build1                           | 8.6.15                 |
| n      | 14  | tcsh                       | tcsh                              | 6.24.10-4build1                        | 6.24.15                |
|        | 15  | Thue                       | *N/A*                             |                                        |                        |
| n      | 16  | TypeScript                 | node-typescript                   | 4.8.4+ds1-2                            | 5.8.2                  |
|        | 17  | Unlambda                   | *N/A*                             |                                        |                        |
| n      | 18  | Vala                       | valac                             | 0.56.16-3build1                        | 0.56.17                |
|        | 19  | Velato                     | *N/A*                             |                                        |                        |
| y      | 20  | Verilog                    | iverilog                          | 12.0-2build2                           | 12.0                   |
| n      | 21  | Vimscript                  | vim                               | 2:9.1.0016-1ubuntu7.8                  | 9.1.1336               |
|        | 22  | Visual Basic               | mono-vbnc                         | (not in Ubuntu 24.04)                  |                        |
| n      | 23  | WebAssembly (Binary)       | wabt                              | 1.0.34+dsfg2+~cs1.0.32-1ubuntu2        | 1.0.37                 |
| n      | 24  | WebAssembly (Text)         | wabt                              | 1.0.34+dsfg2+~cs1.0.32-1ubuntu2        | 1.0.37                 |
|        | 25  | Whitespace                 | *N/A*                             |                                        |                        |
| n      | 26  | XSLT                       | xsltproc                          | 1.1.39-0exp1ubuntu0.24.04.2            |                        |
| n      | 27  | Yabasic                    | yabasic                           | 1:2.90.3-1                             | 2.91.2                 |
| n      | 28  | Yorick                     | yorick                            | 2.2.04+dfsg1-12build3                  |                        |
| n      | 29  | Zoem                       | zoem                              | 21-341-1                               |                        |
| n      | 30  | zsh                        | zsh                               | 5.9-6ubuntu2                           | 5.9                    |
| n      | 31  | A+                         | aplus-fsf                         | 4.22.1-12                              |                        |
| n      | 32  | Ada                        | gnat                              | 13.2ubuntu2                            | (via gcc)              |
| n      | 33  | AFNIX                      | afnix                             | 3.8.0-1                                |                        |
|        | 34  | Aheui                      | *N/A*                             |                                        |                        |
| n      | 35  | ALGOL 68                   | algol68g                          | 3.1.2-1                                | 3.4.2                  |
|        | 36  | Ante                       | *N/A*                             |                                        |                        |
| n      | 37  | AspectJ                    | aspectj                           | 1.9.5-2                                | 1.9.22.1               |
| n      | 38  | Asymptote                  | asymptote                         | 2.87+ds-1build2                        | 3.02                   |
| y      | 39  | ATS                        | ats2-lang                         | 0.4.2-1.1                              | 0.4.2                  |
| n      | 40  | Awk                        | gawk                              | 1:5.2.1-2build3                        | 5.3.2                  |
| n      | 41  | bash                       | bash                              | 5.2.21-2ubuntu4                        | (core package)         |
| n      | 42  | bc                         | bc                                | 1.07.1-3ubuntu4                        | 1.08.1                 |
| y      | 43  | BeanShell                  | bsh                               | 2.0b4-20                               | 2.0b5.jar              |
|        | 44  | Befunge                    | *N/A*                             |                                        |                        |
|        | 45  | BLC8                       | *N/A*                             |                                        |                        |
|        | 46  | Brainfuck                  | bf                                | (not in Ubuntu 24.04)                  |                        |
| n      | 47  | C                          | gcc                               | 4:13.2.0-7ubuntu1                      | (core package)         |
| n      | 48  | C++                        | g++                               | 4:13.2.0-7ubuntu1                      | (core package)         |
| n      | 49  | C#                         | mono-mcs                          | 6.8.0.105+dfsg-3.6ubuntu2              | 6.12.0.182 (mono)      |
|        | 50  | Chef                       | *N/A*                             |                                        |                        |
| n      | 51  | Clojure                    | clojure                           | 1.11.1-2                               | 1.12.0.1530            |
| n      | 52  | CMake                      | cmake                             | 3.28.3-1build7                         | 3.31.6                 |
| n      | 53  | Cobol                      | gnucobol4                         | 4.0~early~20200606-6.1build1           | 3.2                    |
| y      | 54  | CoffeeScript               | coffeescript                      | 2.7.0+dfsg1-1                          | 2.7.0                  |
| n      | 55  | Common Lisp                | clisp                             | 1:2.49.20210628.gitde01f0f-3.1build3   | 2.49.95-unstable-2024-12-28 |
| n      | 56  | Crystal                    | crystal                           | 1.11.2+dfsg-1build3                    | 1.15.1                 |
| n      | 57  | D                          | gdc                               | 4:13.2.0-7ubuntu1                      | 1.40.1 (ldc)           |
|        | 58  | dc                         | dc                                | 1.07.1-3ubuntu4                        | (via bc)               |
| n      | 59  | Dhall                      | dhall                             | 1.41.2-1                               | 1.42.2                 |
| n      | 60  | Elixir                     | elixir                            | 1.14.0.dfsg-2                          | 1.18.3                 |
| n      | 61  | Emacs Lisp                 | emacs-nox                         | 1:29.3+1-1ubuntu2                      | 30.1                   |
| n      | 62  | Erlang                     | erlang                            | 1:25.3.2.8+dfsg-1ubuntu4.4             | 27.3.3                 |
| n      | 63  | Execline                   | execline                          | 2.9.4.0-1build2                        | 2.9.6.1                |
| n      | 64  | F#                         | fsharp                            | 4.0.0.4+dfsg2-2build1                  | 4.0.1.1                |
|        | 65  | FALSE                      | *N/A*                             |                                        |                        |
| y      | 66  | Flex                       | flex                              | 2.6.4-8.2build1                        | 2.6.4                  |
| n      | 67  | Fish                       | fish                              | 3.7.0-1                                | 4.0.2                  |
| n      | 68  | Forth                      | gforth                            | 0.7.3+dfsg-9build4.1                   | 0.7.9_20230518         |
| n      | 69  | FORTRAN77                  | f2c                               | 20200916-1                             | 20240312               |
| n      | 70  | Fortran90                  | gfortran                          | 4:13.2.0-7ubuntu1                      | (via gcc)              |
| n      | 71  | Gambas script              | gambas3-scripter, gambas3-gb-pcre | 3.19.0-2ubuntu10                       |                        |
| n      | 72  | GAP                        | gap                               | 4.12.1-2build2                         | 4.14.0                 |
| n      | 73  | GDB                        | gdb                               | 15.0.50.20240403-0ubuntu1              | 16.2                   |
| n      | 74  | GEL (Genius)               | genius                            | 1.0.27-1build4                         |                        |
| n      | 75  | Gnuplot                    | gnuplot                           | 6.0.0+dfsg1-1ubuntu3                   | 6.0.2                  |
| n      | 76  | Go                         | golang                            | 2:1.22~2build1                         | 1.24.2                 |
|        | 77  | GolfScript                 | *N/A*                             |                                        |                        |
| n      | 78  | G-Portugol                 | gpt                               | 1.1-8                                  |                        |
|        | 79  | Grass                      | *N/A*                             |                                        |                        |
| n      | 80  | Groovy                     | groovy                            | 2.4.21-10                              | 4.0.26                 |
| n      | 81  | Gzip                       | gzip                              | 1.12-1ubuntu3                          | 1.14                   |
| n      | 82  | Haskell                    | ghc                               | 9.4.7-3                                | 9.8.4                  |
| n      | 83  | Haxe                       | haxe                              | 1:4.3.3-1build2                        | 4.3.6                  |
|        | 84  | Icon                       | icont, iconx                      | 9.4.3-7ubuntu1                         |                        |
| n      | 85  | INTERCAL                   | intercal                          | 30:0.30-6                              | 0.31                   |
| o      | 86  | Jasmin                     | jasmin-sable                      | 2.5.0-2                                | 2.4                    |
| n      | 87  | Java                       | openjdk-21-jdk                    | 21.0.8+9~us1-0ubuntu1~24.04.1          | (via jdk)              |
| n      | 88  | JavaScript                 | nodejs                            | 18.19.1+dfsg-6ubuntu5                  | 22.14.0                |
| y      | 89  | Jq                         | jq                                | 1.7.1-3ubuntu0.24.04.1                 | 1.7.1                  |
| n      | 90  | JSFuck                     | nodejs                            | 18.19.1+dfsg-6ubuntu5                  | 22.14.0                |
| n      | 91  | Kotlin                     | kotlin                             | 1.3.31+ds1-1ubuntu1                    | 2.1.20                 |
| n      | 92  | ksh                        | ksh                               | 20240113                               | 2020.0.0               |
|        | 93  | Lazy K                     | *N/A*                             |                                        |                        |
| y      | 94  | Lisaac                     | lisaac                            | 1:0.39~rc1-3.1                         |                        |
| n      | 95  | LiveScript                 | livescript                        | 1.6.1+dfsg-3                           |                        |
| n      | 96  | LLVM asm                   | llvm                              | 1:18.0-59~exp2                         | 19.1.7                 |
|        | 97  | LOLCODE                    | *N/A*                             |                                        |                        |
| o      | 98  | Lua                        | lua5.4                            | 5.4.6-3build2                          | 5.2.4                  |
| n      | 99  | M4                         | m4                                | 1.4.19-4build1                         | (core package)         |
| n      | 100 | Makefile                   | make                              | 4.3-4.1build2                          | (core package)         |
| n      | 101 | MiniZinc                   | minizinc                          | 2.8.2+dfsg1-1build2                    | 2.9.2                  |
|        | 102 | Modula-2                   | *N/A*                             |                                        |                        |
| n      | 103 | MSIL                       | mono-devel                        | 6.8.0.105+dfsg-3.6ubuntu2              | 6.12.0.182 (mono)      |
|        | 104 | Mustache                   | ruby-mustache                     | 1.1.1-2                                |                        |
| n      | 105 | NASM                       | nasm                              | 2.16.01-1build1                        | 2.16.03                |
| n      | 106 | Neko                       | neko                              | 2.3.0-2build2                          | 2.3.0                  |
| n      | 107 | Nickle                     | nickle                            | 2.97build2                             |                        |
| n      | 108 | Nim                        | nim                               | 1.6.14-1ubuntu2                        | (use nim2)             |
| n      | 109 | Objective-C                | gobjc                             | 4:13.2.0-7ubuntu1                      | (via gcc)              |
| n      | 110 | OCaml                      | ocaml                             | 4.14.1-1ubuntu1                        | 5.3.0                  |
| n      | 111 | Octave                     | octave                            | 8.4.0-1build5                          | 10.1.0                 |
|        | 112 | Ook!                       | *N/A*                             |                                        |                        |
| n      | 113 | PARI/GP                    | pari-gp                           | 2.15.4-2.1build1                       | 2.17.2                 |
| n      | 114 | Parser 3                   | parser3-cgi                       | 3.4.6-4                                |                        |
| n      | 115 | Pascal                     | fp-compiler                       | 3.2.2+dfsg-32                          | 3.2.2                  |
| n      | 116 | Perl 5                     | perl                              | 5.38.2-3.2ubuntu0.1                    | 5.40.0                 |
| n      | 117 | Perl 6                     | rakudo                            | 2022.12-1                              | 2025.03                |
| n      | 118 | PHP                        | php-cli                           | 2:8.3+93ubuntu2                        | (via php82/php83)      |
|        | 119 | Piet                       | *N/A*                             |                                        |                        |
| n      | 120 | Pike                       | pike8.0                           | 8.0.1738-1.3ubuntu1                    |                        |
| n      | 121 | PostScript                 | ghostscript                       | 10.02.1~dfsg1-0ubuntu7.7               | (via ghostscript)      |
| n      | 122 | Prolog                     | swi-prolog                        | 9.0.4+dfsg-3.1ubuntu4                  | 9.2.9                  |
| y      | 123 | Promela (Spin)             | spin                              | 6.5.2+dfsg-1                           | 6.5.2                  |
| n      | 124 | Python                     | python3                           | 3.12.3-0ubuntu1                        | 3.12.10                |
| n      | 125 | R                          | r-base                            | 4.3.3-2build2                          | (via r)                |
| n      | 126 | Ratfor                     | ratfor                            | 1.05-2                                 |                        |
| n      | 127 | rc                         | rc                                | 1.7.4+97.gceb59bb-5build2              | (via rc)               |
| n      | 128 | REXX                       | regina-rexx                       | 3.9.5+dfsg1-0.1                        |                        |

---
GitHub: https://github.com/NixOS/nixpkgs/issues/131492
