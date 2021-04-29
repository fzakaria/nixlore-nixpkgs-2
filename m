From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pytest-helpers-namespace: add missing dependency
Date: Thu, 29 Apr 2021 07:26:53 +0000
Message-ID: <121122.c829002928@nixpkgs.nixlore.dev>
In-Reply-To: <121122@nixpkgs.nixlore.dev>
References: <121122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121122#issuecomment-829002928
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121122` at 23aa18c2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages built successfully:

- img2pdf (python38Packages.img2pdf)
- ocrmypdf
- pdfarranger
- python38Packages.pikepdf
- python38Packages.pypiserver
- python38Packages.pytest-helpers-namespace
- python38Packages.setuptools-declarative-requirements
- python39Packages.img2pdf
- python39Packages.pikepdf
- python39Packages.pypiserver
- python39Packages.pytest-helpers-namespace
- python39Packages.setuptools-declarative-requirements

  4 suggestions:

- warning: unused-argument

Unused argument: `fetchPypi`.
Near pkgs/development/python-modules/pypiserver/default.nix:1:23:
```
  |
1 | { buildPythonPackage, fetchPypi, fetchFromGitHub, lib, passlib, pytestCheckHook
  |                       ^
```
- warning: unused-argument

Unused argument: `setuptools`.
Near pkgs/development/python-modules/setuptools-declarative-requirements/default.nix:1:68:
```
  |
1 | { buildPythonPackage, fetchPypi, lib, pypiserver, pytestCheckHook, setuptools
  |                                                                    ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/setuptools-declarative-requirements/default.nix:23:0:
```
   |
23 |     description = "Declarative setuptools Config Requirements Files Support";
   | ^
```
- warning: unused-argument

Unused argument: `setuptools_scm`.
Near pkgs/development/python-modules/pypiserver/default.nix:2:31:
```
  |
2 | , setuptools, setuptools-git, setuptools_scm, twine, webtest }:
  |                               ^
```
--------

Result of `nixpkgs-review pr 121122` at 23aa18c2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages built successfully:

- img2pdf (python38Packages.img2pdf)
- ocrmypdf
- pdfarranger
- python38Packages.pikepdf
- python38Packages.pypiserver
- python38Packages.pytest-helpers-namespace
- python38Packages.setuptools-declarative-requirements
- python39Packages.img2pdf
- python39Packages.pikepdf
- python39Packages.pypiserver
- python39Packages.pytest-helpers-namespace
- python39Packages.setuptools-declarative-requirements

  4 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/setuptools-declarative-requirements/default.nix:23:0:
```
   |
23 |     description = "Declarative setuptools Config Requirements Files Support";
   | ^
```
- warning: unused-argument

Unused argument: `setuptools_scm`.
Near pkgs/development/python-modules/pypiserver/default.nix:2:31:
```
  |
2 | , setuptools, setuptools-git, setuptools_scm, twine, webtest }:
  |                               ^
```
- warning: unused-argument

Unused argument: `setuptools`.
Near pkgs/development/python-modules/setuptools-declarative-requirements/default.nix:1:68:
```
  |
1 | { buildPythonPackage, fetchPypi, lib, pypiserver, pytestCheckHook, setuptools
  |                                                                    ^
```
- warning: unused-argument

Unused argument: `fetchPypi`.
Near pkgs/development/python-modules/pypiserver/default.nix:1:23:
```
  |
1 | { buildPythonPackage, fetchPypi, fetchFromGitHub, lib, passlib, pytestCheckHook
  |                       ^
```
