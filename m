From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glcontext: init at 2.3.3 and add as moderngl dep
Date: Sat, 01 May 2021 22:15:25 +0000
Message-ID: <121439.c830702029@nixpkgs.nixlore.dev>
In-Reply-To: <121439@nixpkgs.nixlore.dev>
References: <121439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121439#issuecomment-830702029
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121439` at 1d56ba0b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- python38Packages.glcontext
- python38Packages.moderngl
- python38Packages.moderngl-window
- python39Packages.glcontext
- python39Packages.moderngl
- python39Packages.moderngl-window

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/moderngl/default.nix:28:0:
```
   |
28 |     description = "High performance rendering for Python 3";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/moderngl_window/default.nix:33:0:
```
   |
33 |     description = "Cross platform helper library for ModernGL making window creation and resource loading simple";
   | ^
```
--------

Result of `nixpkgs-review pr 121439` at 1d56ba0b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- python38Packages.glcontext
- python38Packages.moderngl
- python38Packages.moderngl-window
- python39Packages.glcontext
- python39Packages.moderngl
- python39Packages.moderngl-window

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/moderngl/default.nix:28:0:
```
   |
28 |     description = "High performance rendering for Python 3";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/moderngl_window/default.nix:33:0:
```
   |
33 |     description = "Cross platform helper library for ModernGL making window creation and resource loading simple";
   | ^
```
