From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.{altgraph,pyinstaller-hooks-contrib,macholib,PyInstaller,keyboard}: init at {0.17,2021.2,1.14,4.3,0.13.5}
Date: Mon, 05 Jul 2021 18:34:07 +0000
Message-ID: <129344.c874275280@nixpkgs.nixlore.dev>
In-Reply-To: <129344@nixpkgs.nixlore.dev>
References: <129344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129344#issuecomment-874275280
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129344` at 975a9709 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- python38Packages.PyInstaller <https://gist.github.com/0ac99edeb759cab878d0dd1ad7412541> (python39Packages.PyInstaller)

  4 packages built successfully:

- python38Packages.altgraph (python39Packages.altgraph)
- python38Packages.keyboard (python39Packages.keyboard)
- python38Packages.macholib (python39Packages.macholib)
- python38Packages.pyinstaller-hooks-contrib (python39Packages.pyinstaller-hooks-contrib)

  4 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/pyinstaller-hooks-contrib/default.nix:13:0:
```
   |
13 |     description = "Community maintained hooks for PyInstaller";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/keyboard/default.nix:17:0:
```
   |
17 |     description = "Hook and simulate keyboard events";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/macholib/default.nix:17:0:
```
   |
17 |     description = "Mach-O header analysis and editing";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/PyInstaller/default.nix:22:0:
```
   |
22 |     description = "Freeze (package) Python programs into stand-alone executables";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 129344` at 2e3d9cd1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- python38Packages.altgraph (python39Packages.altgraph)
- python38Packages.keyboard (python39Packages.keyboard)
- python38Packages.macholib (python39Packages.macholib)
- python38Packages.pyinstaller (python39Packages.pyinstaller)
- python38Packages.pyinstaller-hooks-contrib (python39Packages.pyinstaller-hooks-contrib)

  4 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/keyboard/default.nix:17:0:
```
   |
17 |     description = "Hook and simulate keyboard events";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/pyinstaller-hooks-contrib/default.nix:13:0:
```
   |
13 |     description = "Community maintained hooks for PyInstaller";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/macholib/default.nix:17:0:
```
   |
17 |     description = "Mach-O header analysis and editing";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/pyinstaller/default.nix:22:0:
```
   |
22 |     description = "Freeze (package) Python programs into stand-alone executables";
   | ^
```
