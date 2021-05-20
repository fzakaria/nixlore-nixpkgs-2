From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pysideShiboken: fix build with python 3.9
Date: Thu, 20 May 2021 08:51:59 +0000
Message-ID: <123778.c844877117@nixpkgs.nixlore.dev>
In-Reply-To: <123778@nixpkgs.nixlore.dev>
References: <123778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123778#issuecomment-844877117
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123778` at 24d76dc6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- natron

  1 package skipped due to time constraints:

- fmbt

  6 packages built successfully:

- python38Packages.pyside
- python38Packages.pysideShiboken
- python38Packages.pysideTools
- python39Packages.pyside
- python39Packages.pysideShiboken
- python39Packages.pysideTools

  4 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pyside/shiboken.nix:67:5:
```
   |
67 |     maintainers = [ ];
   |     ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '"${GENERATORRUNNER_PLUGIN_DIR}"' doesn't match anything in file 'generator/CMakeLists.txt'
Near pkgs/development/python-modules/pyside/shiboken.nix:64:0:
```
   |
64 |     description = "Plugin (front-end) for pyside-generatorrunner, that generates bindings for C++ libraries using CPython source code";
   | ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/pyside/shiboken.nix:65:5:
```
   |
65 |     license = licenses.gpl2;
   |     ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/pyside/shiboken.nix:64:0:
```
   |
64 |     description = "Plugin (front-end) for pyside-generatorrunner, that generates bindings for C++ libraries using CPython source code";
   | ^
```
--------

Result of `nixpkgs-review pr 123778` at 24d76dc6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- natron

  2 packages skipped due to time constraints:

- fmbt
- tests.trivial

  6 packages built successfully:

- python38Packages.pyside
- python38Packages.pysideShiboken
- python38Packages.pysideTools
- python39Packages.pyside
- python39Packages.pysideShiboken
- python39Packages.pysideTools

  4 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/pyside/shiboken.nix:64:0:
```
   |
64 |     description = "Plugin (front-end) for pyside-generatorrunner, that generates bindings for C++ libraries using CPython source code";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pyside/shiboken.nix:67:5:
```
   |
67 |     maintainers = [ ];
   |     ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '"${GENERATORRUNNER_PLUGIN_DIR}"' doesn't match anything in file 'generator/CMakeLists.txt'
Near pkgs/development/python-modules/pyside/shiboken.nix:64:0:
```
   |
64 |     description = "Plugin (front-end) for pyside-generatorrunner, that generates bindings for C++ libraries using CPython source code";
   | ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/pyside/shiboken.nix:65:5:
```
   |
65 |     license = licenses.gpl2;
   |     ^
```
