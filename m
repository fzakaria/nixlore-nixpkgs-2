From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.breathe: 4.30.0 -> 4.31.0
Date: Wed, 15 Sep 2021 05:49:42 +0000
Message-ID: <137963.c919719785@nixpkgs.nixlore.dev>
In-Reply-To: <137963@nixpkgs.nixlore.dev>
References: <137963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137963#issuecomment-919719785
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137963` at 2b6eb566 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.breathe
- python39Packages.breathe

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/breathe/default.nix:20:0:
```
   |
20 |     description = "Sphinx Doxygen renderer";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/breathe/default.nix:17:3:
```
   |
17 |   meta = {
   |   ^
```
--------

Result of `nixpkgs-review pr 137963` at 2b6eb566 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.breathe
- python39Packages.breathe

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/breathe/default.nix:17:3:
```
   |
17 |   meta = {
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/breathe/default.nix:20:0:
```
   |
20 |     description = "Sphinx Doxygen renderer";
   | ^
```
