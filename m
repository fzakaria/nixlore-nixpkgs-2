From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] knightos-scas: 0.4.6 -> 0.5.3, knightos-z80e: 0.5.0 -> 0.5.2
Date: Thu, 26 Nov 2020 01:39:35 +0000
Message-ID: <99272.c734023934@nixpkgs.nixlore.dev>
In-Reply-To: <99272@nixpkgs.nixlore.dev>
References: <99272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99272#issuecomment-734023934
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 99272` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- knightos-z80e

  1 package built:

- knightos-scas
```
[ 93%] Linking C executable bin/z80e-sdl
/nix/store/p3kn26g5nhmx6spn37ar3mn0xjbzks3g-binutils-2.31.1/bin/ld: /nix/store/jy7x1m9rjkprnx04kph10i8y4a2s0drx-scas-0.5.0/lib/libscas.so: undefined reference to `scas_log'
/nix/store/p3kn26g5nhmx6spn37ar3mn0xjbzks3g-binutils-2.31.1/bin/ld: /nix/store/jy7x1m9rjkprnx04kph10i8y4a2s0drx-scas-0.5.0/lib/libscas.so: undefined reference to `scas_log_indent'
/nix/store/p3kn26g5nhmx6spn37ar3mn0xjbzks3g-binutils-2.31.1/bin/ld: /nix/store/jy7x1m9rjkprnx04kph10i8y4a2s0drx-scas-0.5.0/lib/libscas.so: undefined reference to `scas_log_deindent'
/nix/store/p3kn26g5nhmx6spn37ar3mn0xjbzks3g-binutils-2.31.1/bin/ld: /nix/store/jy7x1m9rjkprnx04kph10i8y4a2s0drx-scas-0.5.0/lib/libscas.so: undefined reference to `scas_abort'
collect2: error: ld returned 1 exit status
make[2]: *** [frontends/sdl/CMakeFiles/z80e-sdl.dir/build.make:195: frontends/sdl/bin/z80e-sdl] Error 1
make[1]: *** [CMakeFiles/Makefile2:257: frontends/sdl/CMakeFiles/z80e-sdl.dir/all] Error 2
make: *** [Makefile:149: all] Error 2
```
