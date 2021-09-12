From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] radian: init at 0.5.11 and provide radianWrapper
Date: Sun, 12 Sep 2021 20:04:51 +0000
Message-ID: <137555.c917701426@nixpkgs.nixlore.dev>
In-Reply-To: <137555@nixpkgs.nixlore.dev>
References: <137555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137555#issuecomment-917701426
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137555` at 5988c7d2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- python38Packages.lineedit
- python38Packages.radian
- python38Packages.rchitect
- python39Packages.lineedit
- python39Packages.radian
- python39Packages.rchitect

  3 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/radian/default.nix:35:0:
```
   |
35 |     description = "A 21 century R console.";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/rchitect/default.nix:35:0:
```
   |
35 |     description = "Interoperate R with Python";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/lineedit/default.nix:28:0:
```
   |
28 |     description = "A readline library based on prompt_toolkit which supports multiple modes.";
   | ^
```
--------

Result of `nixpkgs-review pr 137555` at 5988c7d2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built successfully:

- python38Packages.lineedit
- python38Packages.radian
- python38Packages.rchitect
- python39Packages.lineedit
- python39Packages.radian
- python39Packages.rchitect
- radianWrapper

  3 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/lineedit/default.nix:28:0:
```
   |
28 |     description = "A readline library based on prompt_toolkit which supports multiple modes.";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/radian/default.nix:35:0:
```
   |
35 |     description = "A 21 century R console.";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/rchitect/default.nix:35:0:
```
   |
35 |     description = "Interoperate R with Python";
   | ^
```
