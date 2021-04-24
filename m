From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cura: 4.8.0 -> 4.9.0
Date: Sat, 24 Apr 2021 15:54:35 +0000
Message-ID: <120533.c826112858@nixpkgs.nixlore.dev>
In-Reply-To: <120533@nixpkgs.nixlore.dev>
References: <120533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120533#issuecomment-826112858
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120533` at 91ca981f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built successfully:

- cura
- curaengine
- python38Packages.libarcus
- python38Packages.libsavitar
- python38Packages.uranium
- python39Packages.libarcus
- python39Packages.libsavitar
- python39Packages.uranium

  4 suggestions:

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

Near pkgs/development/python-modules/libarcus/default.nix:27:0:
```
   |
27 |     description = "Communication library between internal components for Ultimaker software";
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
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`agpl3` is a deprecated license, please check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/misc/curaengine/default.nix:22:5:
```
   |
22 |     license = licenses.agpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 120533` at 91ca981f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built successfully:

- cura
- curaengine
- python38Packages.libarcus
- python38Packages.libsavitar
- python38Packages.uranium
- python39Packages.libarcus
- python39Packages.libsavitar
- python39Packages.uranium

  3 suggestions:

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
