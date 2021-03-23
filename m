From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdhomerun-config-gui: 20200907 -> 20210224
Date: Tue, 23 Mar 2021 06:07:06 +0000
Message-ID: <117321.c804644436@nixpkgs.nixlore.dev>
In-Reply-To: <117321@nixpkgs.nixlore.dev>
References: <117321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117321#issuecomment-804644436
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117321` at ef5c13df run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- hdhomerun-config-gui

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/video/hdhomerun-config-gui/default.nix:18:3:
```
   |
18 |   installPhase = ''
   |   ^
```
- warning: unused-argument

Unused argument: `gcc`.
Near pkgs/applications/video/hdhomerun-config-gui/default.nix:1:40:
```
  |
1 | { lib, stdenv, fetchurl, libhdhomerun, gcc, gnumake, pkg-config, gtk2 }:
  |                                        ^
```
- warning: unused-argument

Unused argument: `gnumake`.
Near pkgs/applications/video/hdhomerun-config-gui/default.nix:1:45:
```
  |
1 | { lib, stdenv, fetchurl, libhdhomerun, gcc, gnumake, pkg-config, gtk2 }:
  |                                             ^
```
--------

Result of `nixpkgs-review pr 117321` at ef5c13df run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- hdhomerun-config-gui

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/video/hdhomerun-config-gui/default.nix:18:3:
```
   |
18 |   installPhase = ''
   |   ^
```
- warning: unused-argument

Unused argument: `gcc`.
Near pkgs/applications/video/hdhomerun-config-gui/default.nix:1:40:
```
  |
1 | { lib, stdenv, fetchurl, libhdhomerun, gcc, gnumake, pkg-config, gtk2 }:
  |                                        ^
```
- warning: unused-argument

Unused argument: `gnumake`.
Near pkgs/applications/video/hdhomerun-config-gui/default.nix:1:45:
```
  |
1 | { lib, stdenv, fetchurl, libhdhomerun, gcc, gnumake, pkg-config, gtk2 }:
  |                                             ^
```
