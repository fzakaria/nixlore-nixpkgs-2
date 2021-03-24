From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] py-spy: 0.3.4 -> 0.3.5
Date: Wed, 24 Mar 2021 20:24:20 +0000
Message-ID: <117510.c806163019@nixpkgs.nixlore.dev>
In-Reply-To: <117510@nixpkgs.nixlore.dev>
References: <117510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117510#issuecomment-806163019
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117510` at 328a3030 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- py-spy

  2 suggestions:

- warning: unused-argument

Unused argument: `pkg-config`.
Near pkgs/development/tools/py-spy/default.nix:1:63:
```
  |
1 | { lib, stdenv, pkgsBuildBuild, rustPlatform, fetchFromGitHub, pkg-config, libunwind, python3 }:
  |                                                               ^
```
- warning: unused-argument

Unused argument: `pkgsBuildBuild`.
Near pkgs/development/tools/py-spy/default.nix:1:16:
```
  |
1 | { lib, stdenv, pkgsBuildBuild, rustPlatform, fetchFromGitHub, pkg-config, libunwind, python3 }:
  |                ^
```
--------

Result of `nixpkgs-review pr 117510` at 328a3030 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- py-spy

  2 suggestions:

- warning: unused-argument

Unused argument: `pkg-config`.
Near pkgs/development/tools/py-spy/default.nix:1:63:
```
  |
1 | { lib, stdenv, pkgsBuildBuild, rustPlatform, fetchFromGitHub, pkg-config, libunwind, python3 }:
  |                                                               ^
```
- warning: unused-argument

Unused argument: `pkgsBuildBuild`.
Near pkgs/development/tools/py-spy/default.nix:1:16:
```
  |
1 | { lib, stdenv, pkgsBuildBuild, rustPlatform, fetchFromGitHub, pkg-config, libunwind, python3 }:
  |                ^
```
