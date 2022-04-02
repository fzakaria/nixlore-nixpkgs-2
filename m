From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cvc5: init at 1.0.0 & symfpu: init at 8fbe139b
Date: Sat, 02 Apr 2022 23:23:58 +0000
Message-ID: <166740.c1086741108@nixpkgs.nixlore.dev>
In-Reply-To: <166740@nixpkgs.nixlore.dev>
References: <166740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166740#issuecomment-1086741108
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On nixos x86_64:

```
builder for '/nix/store/vvwb79x55a4vpn8ri40wpr8fv22bhssq-cvc5-0.0.7.drv' failed with exit code 2; last 10 log lines:
  make[2]: *** [src/parser/CMakeFiles/cvc5parser-objs.dir/build.make:108: src/parser/CMakeFiles/cvc5parser-objs.dir/antlr_input.cpp.o] Error 1
  make[2]: *** Waiting for unfinished jobs....
  In file included from /build/source/src/parser/antlr_input_imports.cpp:59:
  /build/source/src/./parser/parser.h:28:10: fatal error: expr/kind.h: No such file or directory
     28 | #include "expr/kind.h"
        |          ^~~~~~~~~~~~~
  compilation terminated.
  make[2]: *** [src/parser/CMakeFiles/cvc5parser-objs.dir/build.make:122: src/parser/CMakeFiles/cvc5parser-objs.dir/antlr_input_imports.cpp.o] Error 1
  make[1]: *** [CMakeFiles/Makefile2:683: src/parser/CMakeFiles/cvc5parser-objs.dir/all] Error 2
  make: *** [Makefile:146: all] Error 2
```

Both build happily for me on macos 10.15 though.
