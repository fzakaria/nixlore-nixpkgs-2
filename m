From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Pslab python lib
Date: Thu, 08 Jul 2021 03:41:58 +0000
Message-ID: <129578.c876099021@nixpkgs.nixlore.dev>
In-Reply-To: <129578@nixpkgs.nixlore.dev>
References: <129578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129578#issuecomment-876099021
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129578` at dc79d014 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.pslab
- python39Packages.pslab

  2 suggestions:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/python-modules/pslab/default.nix:1:8:
```
  |
1 | { lib, stdenv, buildPythonPackage, fetchPypi, isPy27, numpy, pyserial, scipy }:
  |        ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/pslab/default.nix:24:5:
```
   |
24 |     license = licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 129578` at dc79d014 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.pslab
- python39Packages.pslab

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/pslab/default.nix:24:5:
```
   |
24 |     license = licenses.gpl3;
   |     ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/python-modules/pslab/default.nix:1:8:
```
  |
1 | { lib, stdenv, buildPythonPackage, fetchPypi, isPy27, numpy, pyserial, scipy }:
  |        ^
```
