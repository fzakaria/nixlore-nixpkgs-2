From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nengo: init at 3.1.0
Date: Mon, 12 Jul 2021 13:47:13 +0000
Message-ID: <130014.c878293790@nixpkgs.nixlore.dev>
In-Reply-To: <130014@nixpkgs.nixlore.dev>
References: <130014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130014#issuecomment-878293790
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130014` at cdeb52af run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.nengo
- python39Packages.nengo

  2 suggestions:

- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/nengo/default.nix:1:53:
```
  |
1 | { stdenv, lib, fetchFromGitHub, buildPythonPackage, python,
  |                                                     ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/python-modules/nengo/default.nix:1:3:
```
  |
1 | { stdenv, lib, fetchFromGitHub, buildPythonPackage, python,
  |   ^
```
--------

Result of `nixpkgs-review pr 130014` at cdeb52af run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.nengo
- python39Packages.nengo

  2 suggestions:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/python-modules/nengo/default.nix:1:3:
```
  |
1 | { stdenv, lib, fetchFromGitHub, buildPythonPackage, python,
  |   ^
```
- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/nengo/default.nix:1:53:
```
  |
1 | { stdenv, lib, fetchFromGitHub, buildPythonPackage, python,
  |                                                     ^
```
