From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcyaml: init at 1.1.0
Date: Tue, 09 Feb 2021 08:56:41 +0000
Message-ID: <98872.c775777169@nixpkgs.nixlore.dev>
In-Reply-To: <98872@nixpkgs.nixlore.dev>
References: <98872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98872#issuecomment-775777169
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 98872` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build and already failed to build on hydra master:

- libcyaml: log https://termbin.com/z3qv <https://termbin.com/z3qv>
```
builder for '/nix/store/kly7k84mzclcaffvwpyfhw7mgb1i11fh-libcyaml-1.1.0.drv' failed with exit code 2; last 10 log lines:
  clang -I include -DVERSION_MAJOR=1 -DVERSION_MINOR=1 -DVERSION_PATCH=0 -DVERSION_DEVEL=0  -std=c11 -Wall -Wextra -pedantic -Wconversion -O2 -DNDEBUG -fPIC  -c -o build/release/shared/src/mem.o src/mem.c
  clang -I include -DVERSION_MAJOR=1 -DVERSION_MINOR=1 -DVERSION_PATCH=0 -DVERSION_DEVEL=0  -std=c11 -Wall -Wextra -pedantic -Wconversion -O2 -DNDEBUG -fPIC  -c -o build/release/shared/src/free.o src/free.c
  clang -I include -DVERSION_MAJOR=1 -DVERSION_MINOR=1 -DVERSION_PATCH=0 -DVERSION_DEVEL=0  -std=c11 -Wall -Wextra -pedantic -Wconversion -O2 -DNDEBUG -fPIC  -c -o build/release/shared/src/load.o src/load.c
  clang -I include -DVERSION_MAJOR=1 -DVERSION_MINOR=1 -DVERSION_PATCH=0 -DVERSION_DEVEL=0  -std=c11 -Wall -Wextra -pedantic -Wconversion -O2 -DNDEBUG -fPIC  -c -o build/release/shared/src/save.o src/save.c
  clang -I include -DVERSION_MAJOR=1 -DVERSION_MINOR=1 -DVERSION_PATCH=0 -DVERSION_DEVEL=0  -std=c11 -Wall -Wextra -pedantic -Wconversion -O2 -DNDEBUG -fPIC  -c -o build/release/shared/src/util.o src/util.c
  clang -I include -DVERSION_MAJOR=1 -DVERSION_MINOR=1 -DVERSION_PATCH=0 -DVERSION_DEVEL=0  -std=c11 -Wall -Wextra -pedantic -Wconversion -O2 -DNDEBUG -fPIC  -c -o build/release/shared/src/utf8.o src/utf8.c
  clang -o build/release/libcyaml.so.1 build/release/shared/src/mem.o build/release/shared/src/free.o build/release/shared/src/load.o build/release/shared/src/save.o build/release/shared/src/util.o build/release/shared/src/utf8.o -lyaml  -Wl,-soname=libcyaml.so.1 -shared
  ld: unknown option: -soname=libcyaml.so.1
  clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
  make: *** [Makefile:130: build/release/libcyaml.so.1] Error 1
```
