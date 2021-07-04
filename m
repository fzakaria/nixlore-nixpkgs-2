From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cura: 4.9.0 -> 4.10.0
Date: Sun, 04 Jul 2021 08:28:35 +0000
Message-ID: <129222.c873545966@nixpkgs.nixlore.dev>
In-Reply-To: <129222@nixpkgs.nixlore.dev>
References: <129222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129222#issuecomment-873545966
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129222` at 84a05811 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages built successfully:

- cura
- curaengine
- python38Packages.libarcus
- python38Packages.libsavitar
- python38Packages.pynest2d
- python38Packages.uranium
- python39Packages.libarcus
- python39Packages.libsavitar
- python39Packages.pynest2d
- python39Packages.uranium

  7 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pynest2d/default.nix:25:3:
```
   |
25 |   meta = with lib; {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/pynest2d/default.nix:28:5:
```
   |
28 |     license = licenses.lgpl3;
   |     ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/libarcus/default.nix:27:0:
```
   |
27 |     description = "Communication library between internal components for Ultimaker software";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/pynest2d/default.nix:26:0:
```
   |
26 |     description = "Python bindings for libnest2d";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/uranium/default.nix:31:0:
```
   |
31 |     description = "A Python framework for building Desktop applications";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/libsavitar/default.nix:26:0:
```
   |
26 |     description = "C++ implementation of 3mf loading with SIP python bindings";
   | ^
```
- warning: unused-argument

Unused argument: `pythonOlder`.
Near pkgs/development/python-modules/pynest2d/default.nix:2:3:
```
  |
2 | , pythonOlder, libnest2d, sip_4, clipper }:
  |   ^
```
--------

Result of `nixpkgs-review pr 129222` at 84a05811 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages built successfully:

- cura
- curaengine
- python38Packages.libarcus
- python38Packages.libsavitar
- python38Packages.pynest2d
- python38Packages.uranium
- python39Packages.libarcus
- python39Packages.libsavitar
- python39Packages.pynest2d
- python39Packages.uranium

  7 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/libsavitar/default.nix:26:0:
```
   |
26 |     description = "C++ implementation of 3mf loading with SIP python bindings";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/uranium/default.nix:31:0:
```
   |
31 |     description = "A Python framework for building Desktop applications";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/pynest2d/default.nix:26:0:
```
   |
26 |     description = "Python bindings for libnest2d";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/libarcus/default.nix:27:0:
```
   |
27 |     description = "Communication library between internal components for Ultimaker software";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pynest2d/default.nix:25:3:
```
   |
25 |   meta = with lib; {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/pynest2d/default.nix:28:5:
```
   |
28 |     license = licenses.lgpl3;
   |     ^
```
- warning: unused-argument

Unused argument: `pythonOlder`.
Near pkgs/development/python-modules/pynest2d/default.nix:2:3:
```
  |
2 | , pythonOlder, libnest2d, sip_4, clipper }:
  |   ^
```
