From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.django-ipware: 3.0.2 -> 3.0.7
Date: Wed, 18 Aug 2021 14:22:27 +0000
Message-ID: <134621.c901157907@nixpkgs.nixlore.dev>
In-Reply-To: <134621@nixpkgs.nixlore.dev>
References: <134621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134621#issuecomment-901157907
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134621` at a1e48b28 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

Result of `nixpkgs-review pr 134621` at a1e48b28 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.django-ipware
- python39Packages.django-ipware

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/django-ipware/default.nix:7:3:
```
  |
7 |   meta = {
  |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/django-ipware/default.nix:8:0:
```
  |
8 |     description = "A Django application to retrieve user's IP address";
  | ^
```
