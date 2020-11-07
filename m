From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parallel: 20200822 -> 20200922
Date: Sat, 07 Nov 2020 13:29:41 +0000
Message-ID: <102684.c723446527@nixpkgs.nixlore.dev>
In-Reply-To: <102684@nixpkgs.nixlore.dev>
References: <102684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102684#issuecomment-723446527
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 102684` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- tebreak

  1 package failed to build:

- jpeg-archive

  2 packages built:

- last
- parallel
```
building
build flags: SHELL=/nix/store/7kzamk0abm530kkr5v106hnc3cfscwkc-bash-4.4-p23/bin/bash PREFIX=\$\(out\) MOZJPEG_PREFIX=/nix/store/v4p0vqcrvc1nfsj5fzcq5iv72rb5jb3a-mozjpeg-3.3.1 LIBJPEG=/nix/store/v4p0vqcrvc1nfsj5fzcq5iv72rb5jb3a-mozjpeg-3.3.1/lib/libjpeg.so
clang -std=c99 -Wall -O3 -I/nix/store/v4p0vqcrvc1nfsj5fzcq5iv72rb5jb3a-mozjpeg-3.3.1/include -c -o src/util.o src/util.c
clang -std=c99 -Wall -O3 -I/nix/store/v4p0vqcrvc1nfsj5fzcq5iv72rb5jb3a-mozjpeg-3.3.1/include -c -o src/edit.o src/edit.c
clang -std=c99 -Wall -O3 -I/nix/store/v4p0vqcrvc1nfsj5fzcq5iv72rb5jb3a-mozjpeg-3.3.1/include -c -o src/smallfry.o src/smallfry.c
cd src/iqa; RELEASE=1 make
make[1]: Entering directory '/private/tmp/nix-build-jpeg-archive-2.2.0.drv-0/source/src/iqa'
gcc -I./include -O2 -Wall -c source/convolve.c -o source/convolve.o
/nix/store/7kzamk0abm530kkr5v106hnc3cfscwkc-bash-4.4-p23/bin/bash: gcc: command not found
make[1]: *** [Makefile:27: source/convolve.o] Error 127
make[1]: Leaving directory '/private/tmp/nix-build-jpeg-archive-2.2.0.drv-0/source/src/iqa'
make: *** [Makefile:39: src/iqa/build/release/libiqa.a] Error 2
```
