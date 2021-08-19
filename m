From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.pybtex-docutils: 1.0.0 -> 1.0.1
Date: Thu, 19 Aug 2021 07:52:35 +0000
Message-ID: <134725.c901691603@nixpkgs.nixlore.dev>
In-Reply-To: <134725@nixpkgs.nixlore.dev>
References: <134725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134725#issuecomment-901691603
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134725` at 1698c2ad run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.pybtex-docutils
- python38Packages.sphinxcontrib-bibtex
- python39Packages.pybtex-docutils
- python39Packages.sphinxcontrib-bibtex

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pybtex-docutils/default.nix:15:3:
```
   |
15 |   meta = with lib; {
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/pybtex-docutils/default.nix:16:0:
```
   |
16 |     description = "A docutils backend for pybtex";
   | ^
```
--------

Result of `nixpkgs-review pr 134725` at 1698c2ad run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.pybtex-docutils
- python38Packages.sphinxcontrib-bibtex
- python39Packages.pybtex-docutils
- python39Packages.sphinxcontrib-bibtex

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pybtex-docutils/default.nix:15:3:
```
   |
15 |   meta = with lib; {
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/pybtex-docutils/default.nix:16:0:
```
   |
16 |     description = "A docutils backend for pybtex";
   | ^
```
