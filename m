From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.django-q: 1.3.8 -> 1.3.9
Date: Wed, 18 Aug 2021 20:37:41 +0000
Message-ID: <134620.c901414332@nixpkgs.nixlore.dev>
In-Reply-To: <134620@nixpkgs.nixlore.dev>
References: <134620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134620#issuecomment-901414332
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134620` at f8a246ac run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- mailman-web (python39Packages.mailman-web)
- python38Packages.django-q
- python38Packages.hyperkitty
- python38Packages.mailman-web
- python39Packages.django-q
- python39Packages.hyperkitty

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/django-q/default.nix:20:0:
```
   |
20 |     description = "A multiprocessing distributed task queue for Django";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/django-q/default.nix:19:3:
```
   |
19 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 134620` at f8a246ac run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- mailman-web (python39Packages.mailman-web)
- python38Packages.django-q
- python38Packages.hyperkitty
- python38Packages.mailman-web
- python39Packages.django-q
- python39Packages.hyperkitty

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/django-q/default.nix:20:0:
```
   |
20 |     description = "A multiprocessing distributed task queue for Django";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/django-q/default.nix:19:3:
```
   |
19 |   meta = with lib; {
   |   ^
```
