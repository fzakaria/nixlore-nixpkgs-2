From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armTrustedFirmwareTools: 2.4 -> 2.5
Date: Sat, 22 May 2021 09:38:55 +0000
Message-ID: <123996.c846382725@nixpkgs.nixlore.dev>
In-Reply-To: <123996@nixpkgs.nixlore.dev>
References: <123996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123996#issuecomment-846382725
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123996` at 8ac72be1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- armTrustedFirmwareTools

  2 suggestions:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/misc/arm-trusted-firmware/default.nix:13:5:
```
   |
13 |     name = "arm-trusted-firmware${lib.optionalString (platform != null) "-${platform}"}-${version}";
   |     ^
```
Near pkgs/misc/arm-trusted-firmware/default.nix:14:12:
```
   |
14 |     inherit version;
   |            ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/misc/arm-trusted-firmware/default.nix:1:33:
```
  |
1 | { lib, stdenv, fetchFromGitHub, fetchpatch, openssl, pkgsCross, buildPackages }:
  |                                 ^
```
--------

Result of `nixpkgs-review pr 123996` at 8ac72be1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  18 packages built successfully:

- armTrustedFirmwareAllwinner
- armTrustedFirmwareQemu
- armTrustedFirmwareRK3328
- armTrustedFirmwareRK3399
- armTrustedFirmwareS905
- ubootBananaPim64
- ubootNanoPCT4
- ubootOdroidC2
- ubootOrangePiZeroPlus2H5
- ubootPine64
- ubootPine64LTS
- ubootPinebook
- ubootPinebookPro
- ubootROCPCRK3399
- ubootRock64
- ubootRockPi4
- ubootRockPro64
- ubootSopine
