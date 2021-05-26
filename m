From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.wit: init at 6.0.0
Date: Wed, 26 May 2021 21:57:13 +0000
Message-ID: <124548.c849147782@nixpkgs.nixlore.dev>
In-Reply-To: <124548@nixpkgs.nixlore.dev>
References: <124548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124548#issuecomment-849147782
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124548` at d11c50e4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.wit
- python39Packages.wit

  4 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/wit/default.nix:6:3:
```
  |
6 |   pname = "wit";
  |   ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/python-modules/wit/default.nix:6:3:
```
  |
6 |   pname = "wit";
  |   ^
```
- warning: unused-argument

Unused argument: `lib`.
Near pkgs/development/python-modules/wit/default.nix:1:3:
```
  |
1 | { lib, buildPythonPackage, fetchPypi
  |   ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/wit/default.nix:7:0:
```
  |
7 |   version = "6.0.0";
  | ^
```
--------

Result of `nixpkgs-review pr 124548` at d11c50e4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.wit
- python39Packages.wit

  4 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/wit/default.nix:6:3:
```
  |
6 |   pname = "wit";
  |   ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/python-modules/wit/default.nix:6:3:
```
  |
6 |   pname = "wit";
  |   ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/wit/default.nix:7:0:
```
  |
7 |   version = "6.0.0";
  | ^
```
- warning: unused-argument

Unused argument: `lib`.
Near pkgs/development/python-modules/wit/default.nix:1:3:
```
  |
1 | { lib, buildPythonPackage, fetchPypi
  |   ^
```
