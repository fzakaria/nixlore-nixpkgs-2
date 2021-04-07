From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] electron-cash: 4.2.0 -> 4.2.4 and fix build
Date: Wed, 07 Apr 2021 13:31:14 +0000
Message-ID: <118723.c814916529@nixpkgs.nixlore.dev>
In-Reply-To: <118723@nixpkgs.nixlore.dev>
References: <118723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118723#issuecomment-814916529
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118723` at c8b99bb8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- electron-cash
- python38Packages.pathvalidate
- python39Packages.pathvalidate

  5 suggestions:

- warning: unused-argument

Unused argument: `pytest`.
Near pkgs/development/python-modules/pathvalidate/default.nix:2:3:
```
  |
2 | , pytest, heapdict, pythonOlder }:
  |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/pathvalidate/default.nix:19:0:
```
   |
19 |     description = "A Python library to sanitize/validate a string such as filenames/file-paths/etc";
   | ^
```
- warning: unused-argument

Unused argument: `heapdict`.
Near pkgs/development/python-modules/pathvalidate/default.nix:2:11:
```
  |
2 | , pytest, heapdict, pythonOlder }:
  |           ^
```
- warning: unused-argument

Unused argument: `qtbase`.
Near pkgs/applications/misc/electron-cash/default.nix:1:42:
```
  |
1 | { lib, fetchFromGitHub, python3Packages, qtbase, fetchpatch, wrapQtAppsHook
  |                                          ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/misc/electron-cash/default.nix:1:50:
```
  |
1 | { lib, fetchFromGitHub, python3Packages, qtbase, fetchpatch, wrapQtAppsHook
  |                                                  ^
```
--------

Result of `nixpkgs-review pr 118723` at c8b99bb8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- electron-cash
- python38Packages.pathvalidate
- python39Packages.pathvalidate

  5 suggestions:

- warning: unused-argument

Unused argument: `heapdict`.
Near pkgs/development/python-modules/pathvalidate/default.nix:2:11:
```
  |
2 | , pytest, heapdict, pythonOlder }:
  |           ^
```
- warning: unused-argument

Unused argument: `qtbase`.
Near pkgs/applications/misc/electron-cash/default.nix:1:42:
```
  |
1 | { lib, fetchFromGitHub, python3Packages, qtbase, fetchpatch, wrapQtAppsHook
  |                                          ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/pathvalidate/default.nix:19:0:
```
   |
19 |     description = "A Python library to sanitize/validate a string such as filenames/file-paths/etc";
   | ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/misc/electron-cash/default.nix:1:50:
```
  |
1 | { lib, fetchFromGitHub, python3Packages, qtbase, fetchpatch, wrapQtAppsHook
  |                                                  ^
```
- warning: unused-argument

Unused argument: `pytest`.
Near pkgs/development/python-modules/pathvalidate/default.nix:2:3:
```
  |
2 | , pytest, heapdict, pythonOlder }:
  |   ^
```
