From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bpython: fix build
Date: Tue, 27 Apr 2021 18:28:01 +0000
Message-ID: <120909.c827823005@nixpkgs.nixlore.dev>
In-Reply-To: <120909@nixpkgs.nixlore.dev>
References: <120909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120909#issuecomment-827823005
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120909` at acc297bb run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- python38Packages.bpython
- python38Packages.curtsies
- python38Packages.cwcwidth
- python39Packages.bpython
- python39Packages.curtsies
- python39Packages.cwcwidth

  3 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/bpython/default.nix:42:0:
```
   |
42 |     description = "A fancy curses interface to the Python interactive interpreter";
   | ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/curtsies/default.nix:1:39:
```
  |
1 | { lib, buildPythonPackage, fetchPypi, fetchpatch, pythonOlder, blessings, mock, nose, pyte, cwcwidth, typing ? null}:
  |                                       ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/bpython/default.nix:24:15:
```
   |
24 |   patches = [ (substituteAll {
   |               ^
```
--------

Result of `nixpkgs-review pr 120909` at 1524b3dd run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- python38Packages.bpython
- python38Packages.curtsies
- python38Packages.cwcwidth
- python39Packages.bpython
- python39Packages.curtsies
- python39Packages.cwcwidth

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/bpython/default.nix:24:15:
```
   |
24 |   patches = [ (substituteAll {
   |               ^
```
