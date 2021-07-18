From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xgeometry-select: deprecate phases
Date: Sun, 18 Jul 2021 16:10:58 +0000
Message-ID: <130540.c882080453@nixpkgs.nixlore.dev>
In-Reply-To: <130540@nixpkgs.nixlore.dev>
References: <130540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130540#issuecomment-882080453
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130540` at 195e90b7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- xgeometry-select

  4 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/tools/X11/xgeometry-select/default.nix:17:3:
```
   |
17 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/X11/xgeometry-select/default.nix:21:3:
```
   |
21 |   installPhase = ''
   |   ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/tools/X11/xgeometry-select/default.nix:26:3:
```
   |
26 |   meta = with lib; {
   |   ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/tools/X11/xgeometry-select/default.nix:4:3:
```
  |
4 |   name     = "${baseName}-${version}";
  |   ^
```
Near pkgs/tools/X11/xgeometry-select/default.nix:6:3:
```
  |
6 |   version  = "0.1";
  |   ^
```
--------

Result of `nixpkgs-review pr 130540` at 195e90b7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- xgeometry-select
