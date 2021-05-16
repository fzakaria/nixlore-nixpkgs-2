From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cookiecutter: 1.7.2 -> 1.7.3
Date: Sun, 16 May 2021 02:18:41 +0000
Message-ID: <123189.c841755122@nixpkgs.nixlore.dev>
In-Reply-To: <123189@nixpkgs.nixlore.dev>
References: <123189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123189#issuecomment-841755122
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123189` at 3f4caf7b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built successfully:

- aws-sam-cli
- cookiecutter (python38Packages.cookiecutter)
- python38Packages.mesa
- python38Packages.transformers
- python39Packages.cookiecutter
- python39Packages.mesa
- python39Packages.transformers

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/cookiecutter/default.nix:31:0:
```
   |
31 |     description = "A command-line utility that creates projects from project templates";
   | ^
```
- warning: python-explicit-check-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-explicit-check-phase.md>

Consider using `pytestCheckHook` in `checkInputs` rather than `checkPhase = "pytest";`.

Near pkgs/development/python-modules/cookiecutter/default.nix:25:3:
```
   |
25 |   checkPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 123189` at 3f4caf7b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built successfully:

- aws-sam-cli
- cookiecutter (python38Packages.cookiecutter)
- python38Packages.mesa
- python38Packages.transformers
- python39Packages.cookiecutter
- python39Packages.mesa
- python39Packages.transformers

  2 suggestions:

- warning: python-explicit-check-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-explicit-check-phase.md>

Consider using `pytestCheckHook` in `checkInputs` rather than `checkPhase = "pytest";`.

Near pkgs/development/python-modules/cookiecutter/default.nix:25:3:
```
   |
25 |   checkPhase = ''
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/cookiecutter/default.nix:31:0:
```
   |
31 |     description = "A command-line utility that creates projects from project templates";
   | ^
```
