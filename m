From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_scala=5F2=5F13:_2.13.4_=E2=86=92_2.13.5?=
Date: Tue, 23 Feb 2021 16:44:09 +0000
Message-ID: <114135.c784339654@nixpkgs.nixlore.dev>
In-Reply-To: <114135@nixpkgs.nixlore.dev>
References: <114135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114135#issuecomment-784339654
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114135` at d3a6f3e2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- scala <https://gist.github.com/0d9b053a38337b062b04ee8da6b62f95> (scala_2_13)

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/compilers/scala/2.x.nix:51:3:
```
   |
51 |   installPhase = ''
   |   ^
```
- warning: unused-argument

Unused argument: `nixosTests`.
Near pkgs/development/compilers/scala/2.x.nix:1:64:
```
  |
1 | { stdenv, lib, fetchurl, makeWrapper, jre, gnugrep, coreutils, nixosTests
  |                                                                ^
```
--------

Result of `nixpkgs-review pr 114135` at d3a6f3e2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- scala <https://gist.github.com/b55513fc4e41e0f3ca9230ea8aac7abe> (scala_2_13)

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/compilers/scala/2.x.nix:51:3:
```
   |
51 |   installPhase = ''
   |   ^
```
- warning: unused-argument

Unused argument: `nixosTests`.
Near pkgs/development/compilers/scala/2.x.nix:1:64:
```
  |
1 | { stdenv, lib, fetchurl, makeWrapper, jre, gnugrep, coreutils, nixosTests
  |                                                                ^
```
