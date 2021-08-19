From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38Packages.django_reversion: 3.0.9 -> 4.0.0
Date: Thu, 19 Aug 2021 06:35:58 +0000
Message-ID: <134655.c901649386@nixpkgs.nixlore.dev>
In-Reply-To: <134655@nixpkgs.nixlore.dev>
References: <134655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134655#issuecomment-901649386
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134655` at 2c6642dd run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.django_reversion
- python39Packages.django_reversion

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/django_reversion/default.nix:22:0:
```
   |
22 |     description = "An extension to the Django web framework that provides comprehensive version control facilities";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/django_reversion/default.nix:21:3:
```
   |
21 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 134655` at 2c6642dd run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.django_reversion
- python39Packages.django_reversion

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/django_reversion/default.nix:21:3:
```
   |
21 |   meta = with lib; {
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/django_reversion/default.nix:22:0:
```
   |
22 |     description = "An extension to the Django web framework that provides comprehensive version control facilities";
   | ^
```
