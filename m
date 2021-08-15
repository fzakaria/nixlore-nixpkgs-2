From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.django-jinja: 2.8.0 -> 2.9.0
Date: Sun, 15 Aug 2021 08:59:35 +0000
Message-ID: <134116.c899018930@nixpkgs.nixlore.dev>
In-Reply-To: <134116@nixpkgs.nixlore.dev>
References: <134116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134116#issuecomment-899018930
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134116` at dca044c7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.django-jinja
- python39Packages.django-jinja

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/django-jinja2/default.nix:9:3:
```
  |
9 |   meta = {
  |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/django-jinja2/default.nix:10:0:
```
   |
10 |     description = "Simple and nonobstructive jinja2 integration with Django";
   | ^
```
--------

Result of `nixpkgs-review pr 134116` at dca044c7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.django-jinja
- python39Packages.django-jinja

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/django-jinja2/default.nix:10:0:
```
   |
10 |     description = "Simple and nonobstructive jinja2 integration with Django";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/django-jinja2/default.nix:9:3:
```
  |
9 |   meta = {
  |   ^
```
