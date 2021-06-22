From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.wxPython=5F4=5F0,_python3Packag?= =?utf-8?q?es.wxPython=5F4=5F1:_add_numpy=E2=80=A6?=
Date: Tue, 22 Jun 2021 10:25:30 +0000
Message-ID: <127768.c865862735@nixpkgs.nixlore.dev>
In-Reply-To: <127768@nixpkgs.nixlore.dev>
References: <127768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127768#issuecomment-865862735
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127768` at 642fadde run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages skipped due to time constraints:

- kicad-small
- kicad-unstable-small
- python38Packages.kicad
- python39Packages.kicad

  10 packages built successfully:

- mavproxy
- printrun
- python38Packages.humblewx
- python38Packages.wxPython_4_0
- python38Packages.wxPython_4_1
- python39Packages.humblewx
- python39Packages.wxPython_4_0
- python39Packages.wxPython_4_1
- quisk
- timeline

  3 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/wxPython/4.1.nix:73:0:
```
   |
73 |     description = "Cross platform GUI toolkit for Python, Phoenix version";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/wxPython/4.0.nix:74:0:
```
   |
74 |     description = "Cross platform GUI toolkit for Python, Phoenix version";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/wxPython/4.0.nix:73:3:
```
   |
73 |   meta = {
   |   ^
```
--------

Result of `nixpkgs-review pr 127768` at 642fadde run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages skipped due to time constraints:

- kicad-small
- kicad-unstable-small
- python38Packages.kicad
- python39Packages.kicad

  11 packages built successfully:

- mavproxy
- playonlinux
- printrun
- python38Packages.humblewx
- python38Packages.wxPython_4_0
- python38Packages.wxPython_4_1
- python39Packages.humblewx
- python39Packages.wxPython_4_0
- python39Packages.wxPython_4_1
- quisk
- timeline

  3 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/wxPython/4.0.nix:74:0:
```
   |
74 |     description = "Cross platform GUI toolkit for Python, Phoenix version";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/wxPython/4.0.nix:73:3:
```
   |
73 |   meta = {
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/wxPython/4.1.nix:73:0:
```
   |
73 |     description = "Cross platform GUI toolkit for Python, Phoenix version";
   | ^
```
