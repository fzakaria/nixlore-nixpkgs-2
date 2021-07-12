From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc-arm-embedded: use numVersion as version, rename version to release
Date: Mon, 12 Jul 2021 11:59:05 +0000
Message-ID: <130008.c878218410@nixpkgs.nixlore.dev>
In-Reply-To: <130008@nixpkgs.nixlore.dev>
References: <130008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130008#issuecomment-878218410
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130008` at d66917c4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- tinygo

  4 packages built successfully:

- blackmagic
- gcc-arm-embedded (gcc-arm-embedded-10)
- gcc-arm-embedded-9
- opentx

  10 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/compilers/gcc-arm-embedded/9/default.nix:50:5:
```
   |
50 |     license = with licenses; [ bsd2 gpl2 gpl3 lgpl21 lgpl3 mit ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/compilers/gcc-arm-embedded/10/default.nix:50:5:
```
   |
50 |     license = with licenses; [ bsd2 gpl2 gpl3 lgpl21 lgpl3 mit ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/compilers/gcc-arm-embedded/10/default.nix:50:5:
```
   |
50 |     license = with licenses; [ bsd2 gpl2 gpl3 lgpl21 lgpl3 mit ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/compilers/gcc-arm-embedded/9/default.nix:50:5:
```
   |
50 |     license = with licenses; [ bsd2 gpl2 gpl3 lgpl21 lgpl3 mit ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/compilers/gcc-arm-embedded/9/default.nix:50:5:
```
   |
50 |     license = with licenses; [ bsd2 gpl2 gpl3 lgpl21 lgpl3 mit ];
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/compilers/gcc-arm-embedded/10/default.nix:33:3:
```
   |
33 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/compilers/gcc-arm-embedded/9/default.nix:33:3:
```
   |
33 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/compilers/gcc-arm-embedded/10/default.nix:50:5:
```
   |
50 |     license = with licenses; [ bsd2 gpl2 gpl3 lgpl21 lgpl3 mit ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/compilers/gcc-arm-embedded/9/default.nix:50:5:
```
   |
50 |     license = with licenses; [ bsd2 gpl2 gpl3 lgpl21 lgpl3 mit ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/compilers/gcc-arm-embedded/10/default.nix:50:5:
```
   |
50 |     license = with licenses; [ bsd2 gpl2 gpl3 lgpl21 lgpl3 mit ];
   |     ^
```
--------

Result of `nixpkgs-review pr 130008` at d66917c4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- tinygo

  11 packages built successfully:

- blackmagic
- gcc-arm-embedded (gcc-arm-embedded-10)
- gcc-arm-embedded-6
- gcc-arm-embedded-7
- gcc-arm-embedded-8
- gcc-arm-embedded-9
- numworks-epsilon
- opentx
- proxmark3
- proxmark3-rrg
- proxmark3-unstable

  25 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/compilers/gcc-arm-embedded/10/default.nix:33:3:
```
   |
33 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/compilers/gcc-arm-embedded/6/default.nix:31:3:
```
   |
31 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/compilers/gcc-arm-embedded/6/default.nix:48:5:
```
   |
48 |     license = with licenses; [ bsd2 gpl2 gpl3 lgpl21 lgpl3 mit ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/compilers/gcc-arm-embedded/9/default.nix:50:5:
```
   |
50 |     license = with licenses; [ bsd2 gpl2 gpl3 lgpl21 lgpl3 mit ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/compilers/gcc-arm-embedded/7/default.nix:48:5:
```
   |
48 |     license = with licenses; [ bsd2 gpl2 gpl3 lgpl21 lgpl3 mit ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/compilers/gcc-arm-embedded/8/default.nix:48:5:
```
   |
48 |     license = with licenses; [ bsd2 gpl2 gpl3 lgpl21 lgpl3 mit ];
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/compilers/gcc-arm-embedded/7/default.nix:31:3:
```
   |
31 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/compilers/gcc-arm-embedded/10/default.nix:50:5:
```
   |
50 |     license = with licenses; [ bsd2 gpl2 gpl3 lgpl21 lgpl3 mit ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/compilers/gcc-arm-embedded/8/default.nix:48:5:
```
   |
48 |     license = with licenses; [ bsd2 gpl2 gpl3 lgpl21 lgpl3 mit ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/compilers/gcc-arm-embedded/6/default.nix:48:5:
```
   |
48 |     license = with licenses; [ bsd2 gpl2 gpl3 lgpl21 lgpl3 mit ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/compilers/gcc-arm-embedded/10/default.nix:50:5:
```
   |
50 |     license = with licenses; [ bsd2 gpl2 gpl3 lgpl21 lgpl3 mit ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/compilers/gcc-arm-embedded/6/default.nix:48:5:
```
   |
48 |     license = with licenses; [ bsd2 gpl2 gpl3 lgpl21 lgpl3 mit ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/compilers/gcc-arm-embedded/9/default.nix:50:5:
```
   |
50 |     license = with licenses; [ bsd2 gpl2 gpl3 lgpl21 lgpl3 mit ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/compilers/gcc-arm-embedded/7/default.nix:48:5:
```
   |
48 |     license = with licenses; [ bsd2 gpl2 gpl3 lgpl21 lgpl3 mit ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/compilers/gcc-arm-embedded/9/default.nix:50:5:
```
   |
50 |     license = with licenses; [ bsd2 gpl2 gpl3 lgpl21 lgpl3 mit ];
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/compilers/gcc-arm-embedded/8/default.nix:31:3:
```
   |
31 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/compilers/gcc-arm-embedded/9/default.nix:50:5:
```
   |
50 |     license = with licenses; [ bsd2 gpl2 gpl3 lgpl21 lgpl3 mit ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/compilers/gcc-arm-embedded/6/default.nix:48:5:
```
   |
48 |     license = with licenses; [ bsd2 gpl2 gpl3 lgpl21 lgpl3 mit ];
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/compilers/gcc-arm-embedded/9/default.nix:33:3:
```
   |
33 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/compilers/gcc-arm-embedded/10/default.nix:50:5:
```
   |
50 |     license = with licenses; [ bsd2 gpl2 gpl3 lgpl21 lgpl3 mit ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/compilers/gcc-arm-embedded/10/default.nix:50:5:
```
   |
50 |     license = with licenses; [ bsd2 gpl2 gpl3 lgpl21 lgpl3 mit ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/compilers/gcc-arm-embedded/7/default.nix:48:5:
```
   |
48 |     license = with licenses; [ bsd2 gpl2 gpl3 lgpl21 lgpl3 mit ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/compilers/gcc-arm-embedded/8/default.nix:48:5:
```
   |
48 |     license = with licenses; [ bsd2 gpl2 gpl3 lgpl21 lgpl3 mit ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/compilers/gcc-arm-embedded/7/default.nix:48:5:
```
   |
48 |     license = with licenses; [ bsd2 gpl2 gpl3 lgpl21 lgpl3 mit ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/compilers/gcc-arm-embedded/8/default.nix:48:5:
```
   |
48 |     license = with licenses; [ bsd2 gpl2 gpl3 lgpl21 lgpl3 mit ];
   |     ^
```
