From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Sbt install check phase
Date: Sun, 21 Feb 2021 15:57:41 +0000
Message-ID: <113920.c782880134@nixpkgs.nixlore.dev>
In-Reply-To: <113920@nixpkgs.nixlore.dev>
References: <113920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113920#issuecomment-782880134
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113920` at 56e8d746 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- sbt-with-scala-native <https://gist.github.com/6394f7e6cb3430a5d933e7f2fa19ebeb>

  1 package built:

- sbt <https://gist.github.com/e90c041f28c1a3feebe8604f18688c47> (simpleBuildTool)

  10 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/build-managers/sbt/default.nix:35:3:
```
   |
35 |   installPhase = ''
   |   ^
```
- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/development/tools/build-managers/sbt/default.nix:27:3:
```
   |
27 |   patchPhase = ''
   |   ^
```
- warning: unused-argument

Unused argument: `common-updater-scripts`.
Near pkgs/development/tools/build-managers/sbt/default.nix:8:3:
```
  |
8 | , common-updater-scripts
  |   ^
```
- warning: unused-argument

Unused argument: `coreutils`.
Near pkgs/development/tools/build-managers/sbt/default.nix:12:3:
```
   |
12 | , coreutils
   |   ^
```
- warning: unused-argument

Unused argument: `git`.
Near pkgs/development/tools/build-managers/sbt/default.nix:9:3:
```
  |
9 | , git
  |   ^
```
- warning: unused-argument

Unused argument: `gnused`.
Near pkgs/development/tools/build-managers/sbt/default.nix:13:3:
```
   |
13 | , gnused
   |   ^
```
- warning: unused-argument

Unused argument: `nix`.
Near pkgs/development/tools/build-managers/sbt/default.nix:11:3:
```
   |
11 | , nix
   |   ^
```
- warning: unused-argument

Unused argument: `nixfmt`.
Near pkgs/development/tools/build-managers/sbt/default.nix:10:3:
```
   |
10 | , nixfmt
   |   ^
```
- warning: unused-argument

Unused argument: `nixosTests`.
Near pkgs/development/tools/build-managers/sbt/default.nix:14:3:
```
   |
14 | , nixosTests
   |   ^
```
- warning: unused-argument

Unused argument: `writeScript`.
Near pkgs/development/tools/build-managers/sbt/default.nix:7:3:
```
  |
7 | , writeScript
  |   ^
```
--------

Result of `nixpkgs-review pr 113920` at 56e8d746 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- sbt <https://gist.github.com/679893c13c7bcf2dc1da0808f06551fb> (simpleBuildTool)
- sbt-with-scala-native <https://gist.github.com/16410c75a98c7fdd951ee9361292bb84>

  10 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/build-managers/sbt/default.nix:35:3:
```
   |
35 |   installPhase = ''
   |   ^
```
- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/development/tools/build-managers/sbt/default.nix:27:3:
```
   |
27 |   patchPhase = ''
   |   ^
```
- warning: unused-argument

Unused argument: `common-updater-scripts`.
Near pkgs/development/tools/build-managers/sbt/default.nix:8:3:
```
  |
8 | , common-updater-scripts
  |   ^
```
- warning: unused-argument

Unused argument: `coreutils`.
Near pkgs/development/tools/build-managers/sbt/default.nix:12:3:
```
   |
12 | , coreutils
   |   ^
```
- warning: unused-argument

Unused argument: `git`.
Near pkgs/development/tools/build-managers/sbt/default.nix:9:3:
```
  |
9 | , git
  |   ^
```
- warning: unused-argument

Unused argument: `gnused`.
Near pkgs/development/tools/build-managers/sbt/default.nix:13:3:
```
   |
13 | , gnused
   |   ^
```
- warning: unused-argument

Unused argument: `nix`.
Near pkgs/development/tools/build-managers/sbt/default.nix:11:3:
```
   |
11 | , nix
   |   ^
```
- warning: unused-argument

Unused argument: `nixfmt`.
Near pkgs/development/tools/build-managers/sbt/default.nix:10:3:
```
   |
10 | , nixfmt
   |   ^
```
- warning: unused-argument

Unused argument: `nixosTests`.
Near pkgs/development/tools/build-managers/sbt/default.nix:14:3:
```
   |
14 | , nixosTests
   |   ^
```
- warning: unused-argument

Unused argument: `writeScript`.
Near pkgs/development/tools/build-managers/sbt/default.nix:7:3:
```
  |
7 | , writeScript
  |   ^
```
