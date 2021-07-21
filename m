From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pybtex: add missing setuptools dependency
Date: Wed, 21 Jul 2021 20:26:25 +0000
Message-ID: <130944.c884476499@nixpkgs.nixlore.dev>
In-Reply-To: <130944@nixpkgs.nixlore.dev>
References: <130944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130944#issuecomment-884476499
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130944` at 9f8aee4d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built successfully:

- python38Packages.pybtex
- python38Packages.pybtex-docutils
- python38Packages.sphinxcontrib-bibtex
- python39Packages.pybtex
- python39Packages.pybtex-docutils
- python39Packages.sphinxcontrib-bibtex
- termpdfpy

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pybtex/default.nix:20:3:
```
   |
20 |   meta = with lib; {
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/pybtex/default.nix:22:0:
```
   |
22 |     description = "A BibTeX-compatible bibliography processor written in Python";
   | ^
```
--------

Result of `nixpkgs-review pr 130944` at 4ddea51b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built successfully:

- python38Packages.pybtex
- python38Packages.pybtex-docutils
- python38Packages.sphinxcontrib-bibtex
- python39Packages.pybtex
- python39Packages.pybtex-docutils
- python39Packages.sphinxcontrib-bibtex
- termpdfpy

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pybtex/default.nix:27:3:
```
   |
27 |   meta = with lib; {
   |   ^
```
