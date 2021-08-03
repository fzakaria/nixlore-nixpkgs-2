From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] applications/misc: deprecate phases
Date: Tue, 03 Aug 2021 20:34:39 +0000
Message-ID: <132541.c892147446@nixpkgs.nixlore.dev>
In-Reply-To: <132541@nixpkgs.nixlore.dev>
References: <132541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132541#issuecomment-892147446
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132541` at ce7537a3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- avrdudess
- emem
- ganttproject-bin
- gollum
- smos
- wavrsocvt

--------

Result of `nixpkgs-review pr 132541` at ce7537a3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages built successfully:

- avrdudess
- azuredatastudio
- emem
- ganttproject-bin
- gollum
- hello-unfree
- minergate
- smos
- wavrsocvt

  11 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/audio/wavrsocvt/default.nix:15:3:
```
   |
15 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/emem/default.nix:20:3:
```
   |
20 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/misc/avrdudess/default.nix:16:3:
```
   |
16 |   buildPhase = ''
   |   ^
```
- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/applications/misc/smos/default.nix:22:16:
```
   |
22 |     homepage = https://smos.online;
   |                ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/misc/emem/default.nix:16:3:
```
   |
16 |   buildPhase = ''
   |   ^
```
- warning: fixup-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/fixup-phase.md>

`fixupPhase` should not be overridden, use `postFixup` instead.

Near pkgs/applications/misc/azuredatastudio/default.nix:80:3:
```
   |
80 |   fixupPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/ganttproject-bin/default.nix:18:3:
```
   |
18 |   installPhase = let
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/avrdudess/default.nix:39:5:
```
   |
39 |     license = licenses.gpl3;
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/hello-unfree/default.nix:9:3:
```
  |
9 |   installPhase = ''
  |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/gollum/default.nix:13:3:
```
   |
13 |   installPhase = let
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/minergate/default.nix:15:3:
```
   |
15 |   installPhase = ''
   |   ^
```
