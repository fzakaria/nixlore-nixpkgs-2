From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update win-spice / win-virtio
Date: Thu, 29 Jul 2021 02:50:28 +0000
Message-ID: <131865.c888758302@nixpkgs.nixlore.dev>
In-Reply-To: <131865@nixpkgs.nixlore.dev>
References: <131865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131865#issuecomment-888758302
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131865` at 06575905 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- win-spice
- win-virtio

  6 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/virtualization/driver/win-virtio/default.nix:17:3:
```
   |
17 |   installPhase =
   |   ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/applications/virtualization/driver/win-virtio/default.nix:30:3:
```
   |
30 |   meta = with lib; {
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/virtualization/driver/win-spice/default.nix:39:3:
```
   |
39 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/virtualization/driver/win-spice/default.nix:52:3:
```
   |
52 |   installPhase =
   |   ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/applications/virtualization/driver/win-spice/default.nix:34:3:
```
   |
34 |   name = "win-spice-0.21";
   |   ^
```
Near pkgs/applications/virtualization/driver/win-spice/default.nix:35:3:
```
   |
35 |   version = "0.21";
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/virtualization/driver/win-virtio/default.nix:13:3:
```
   |
13 |   buildPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 131865` at 06575905 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- win-spice
- win-virtio

  6 suggestions:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/applications/virtualization/driver/win-spice/default.nix:34:3:
```
   |
34 |   name = "win-spice-0.21";
   |   ^
```
Near pkgs/applications/virtualization/driver/win-spice/default.nix:35:3:
```
   |
35 |   version = "0.21";
   |   ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/applications/virtualization/driver/win-virtio/default.nix:30:3:
```
   |
30 |   meta = with lib; {
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/virtualization/driver/win-virtio/default.nix:13:3:
```
   |
13 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/virtualization/driver/win-spice/default.nix:39:3:
```
   |
39 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/virtualization/driver/win-spice/default.nix:52:3:
```
   |
52 |   installPhase =
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/virtualization/driver/win-virtio/default.nix:17:3:
```
   |
17 |   installPhase =
   |   ^
```
