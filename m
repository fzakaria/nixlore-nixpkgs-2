From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38Packages.django-ipware: 3.0.7 -> 4.0.0
Date: Mon, 23 Aug 2021 09:32:43 +0000
Message-ID: <135338.c903601829@nixpkgs.nixlore.dev>
In-Reply-To: <135338@nixpkgs.nixlore.dev>
References: <135338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135338#issuecomment-903601829
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135338` at c3d7b5cf run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.django-ipware
- python39Packages.django-ipware

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/django-ipware/default.nix:8:0:
```
  |
8 |     description = "A Django application to retrieve user's IP address";
  | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/django-ipware/default.nix:7:3:
```
  |
7 |   meta = {
  |   ^
```
--------

Result of `nixpkgs-review pr 135338` at c3d7b5cf run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.django-ipware
- python39Packages.django-ipware

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/django-ipware/default.nix:8:0:
```
  |
8 |     description = "A Django application to retrieve user's IP address";
  | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/django-ipware/default.nix:7:3:
```
  |
7 |   meta = {
  |   ^
```
