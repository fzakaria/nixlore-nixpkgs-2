From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] paperless-ng: init at 1.4.5
Date: Fri, 14 May 2021 23:24:04 +0000
Message-ID: <123046.c841547587@nixpkgs.nixlore.dev>
In-Reply-To: <123046@nixpkgs.nixlore.dev>
References: <123046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123046#issuecomment-841547587
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123046` at 016a9013 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages built successfully:

- paperless-ng
- python38Packages.concurrent-log-handler
- python38Packages.inotify-simple
- python38Packages.inotifyrecursive
- python38Packages.tika
- python38Packages.watchgod
- python39Packages.concurrent-log-handler
- python39Packages.inotify-simple
- python39Packages.inotifyrecursive
- python39Packages.tika
- python39Packages.watchgod
- xkeysnail

  11 suggestions:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/python-modules/inotifyrecursive/default.nix:2:3:
```
  |
2 | , stdenv
  |   ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/python-modules/watchgod/default.nix:2:3:
```
  |
2 | , stdenv
  |   ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/watchgod/default.nix:17:0:
```
   |
17 |     description = "Simple, modern file watching and code reload in python.";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/inotifyrecursive/default.nix:20:0:
```
   |
20 |     description = "Simple recursive inotify watches for Python";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/tika/default.nix:24:0:
```
   |
24 |     description = "A Python binding to the Apache Tika™ REST services";
   | ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/applications/office/paperless-ng/default.nix:1:3:
```
  |
1 | { stdenv
  |   ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/python-modules/tika/default.nix:2:3:
```
  |
2 | , stdenv
  |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/inotify-simple/default.nix:17:0:
```
   |
17 |     description = "A simple Python wrapper around inotify";
   | ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/inotifyrecursive/default.nix:22:5:
```
   |
22 |     license = licenses.lgpl3;
   |     ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/concurrent-log-handler/default.nix:20:0:
```
   |
20 |     description = "An additional log handler for Python's standard logging package";
   | ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/python-modules/concurrent-log-handler/default.nix:2:3:
```
  |
2 | , stdenv
  |   ^
```
--------

Result of `nixpkgs-review pr 123046` at 016a9013 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  13 packages built successfully:

- paperless
- paperless-ng
- python38Packages.concurrent-log-handler
- python38Packages.inotify-simple
- python38Packages.inotifyrecursive
- python38Packages.tika
- python38Packages.watchgod
- python39Packages.concurrent-log-handler
- python39Packages.inotify-simple
- python39Packages.inotifyrecursive
- python39Packages.tika
- python39Packages.watchgod
- xkeysnail

  11 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/tika/default.nix:24:0:
```
   |
24 |     description = "A Python binding to the Apache Tika™ REST services";
   | ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/python-modules/concurrent-log-handler/default.nix:2:3:
```
  |
2 | , stdenv
  |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/inotify-simple/default.nix:17:0:
```
   |
17 |     description = "A simple Python wrapper around inotify";
   | ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/python-modules/tika/default.nix:2:3:
```
  |
2 | , stdenv
  |   ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/concurrent-log-handler/default.nix:20:0:
```
   |
20 |     description = "An additional log handler for Python's standard logging package";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/watchgod/default.nix:17:0:
```
   |
17 |     description = "Simple, modern file watching and code reload in python.";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/inotifyrecursive/default.nix:20:0:
```
   |
20 |     description = "Simple recursive inotify watches for Python";
   | ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/inotifyrecursive/default.nix:22:5:
```
   |
22 |     license = licenses.lgpl3;
   |     ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/applications/office/paperless-ng/default.nix:1:3:
```
  |
1 | { stdenv
  |   ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/python-modules/inotifyrecursive/default.nix:2:3:
```
  |
2 | , stdenv
  |   ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/python-modules/watchgod/default.nix:2:3:
```
  |
2 | , stdenv
  |   ^
```
