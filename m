From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] julia: init julia_16
Date: Tue, 30 Mar 2021 05:05:46 +0000
Message-ID: <118000.c809911466@nixpkgs.nixlore.dev>
In-Reply-To: <118000@nixpkgs.nixlore.dev>
References: <118000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118000#issuecomment-809911466
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118000` at 66a76e3b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- julia (julia_16)

  4 suggestions:

- warning: unused-argument

Unused argument: `zlib`.
Near pkgs/development/compilers/julia/1.6.nix:5:34:
```
  |
5 | , libunwind, readline, utf8proc, zlib, gmp
  |                                  ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/compilers/julia/1.6.nix:36:5:
```
   |
36 |     ./use-system-utf8proc-julia-1.3.patch
   |     ^
```
- warning: unnecessary-parallel-building <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md>

Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/development/compilers/julia/1.6.nix:56:3:
```
   |
56 |   enableParallelBuilding = true;
   |   ^
```
- warning: unused-argument

Unused argument: `readline`.
Near pkgs/development/compilers/julia/1.6.nix:5:14:
```
  |
5 | , libunwind, readline, utf8proc, zlib, gmp
  |              ^
```
