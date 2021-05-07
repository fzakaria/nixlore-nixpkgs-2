From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] torf-cli: init at 3.4.0
Date: Fri, 07 May 2021 07:26:36 +0000
Message-ID: <121989.c834132813@nixpkgs.nixlore.dev>
In-Reply-To: <121989@nixpkgs.nixlore.dev>
References: <121989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121989#issuecomment-834132813
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121989` at 1cfa1724 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- python38Packages.flatbencode
- python38Packages.torf
- python39Packages.flatbencode
- python39Packages.torf
- torf-cli

  4 suggestions:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/python-modules/flatbencode/default.nix:1:3:
```
  |
1 | { stdenv, lib, fetchFromGitHub, buildPythonPackage, hypothesis, pytestCheckHook
  |   ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/tools/misc/torf-cli/default.nix:1:3:
```
  |
1 | { stdenv, lib, python3Packages, fetchFromGitHub }:
  |   ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/python-modules/torf/default.nix:1:3:
```
  |
1 | { stdenv, lib, fetchFromGitHub, buildPythonPackage, pythonOlder, flatbencode
  |   ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/torf/default.nix:21:0:
```
   |
21 |     description =
   | ^
```
--------

Result of `nixpkgs-review pr 121989` at 1cfa1724 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- python38Packages.flatbencode
- python38Packages.torf
- python39Packages.flatbencode
- python39Packages.torf
- torf-cli

  4 suggestions:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/tools/misc/torf-cli/default.nix:1:3:
```
  |
1 | { stdenv, lib, python3Packages, fetchFromGitHub }:
  |   ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/python-modules/torf/default.nix:1:3:
```
  |
1 | { stdenv, lib, fetchFromGitHub, buildPythonPackage, pythonOlder, flatbencode
  |   ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/python-modules/flatbencode/default.nix:1:3:
```
  |
1 | { stdenv, lib, fetchFromGitHub, buildPythonPackage, hypothesis, pytestCheckHook
  |   ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/torf/default.nix:21:0:
```
   |
21 |     description =
   | ^
```
