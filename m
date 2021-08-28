From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.django-haystack: 3.0 -> 3.1.1
Date: Sat, 28 Aug 2021 07:20:08 +0000
Message-ID: <136013.c907586314@nixpkgs.nixlore.dev>
In-Reply-To: <136013@nixpkgs.nixlore.dev>
References: <136013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136013#issuecomment-907586314
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136013` at 86632bc0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- mailman-web (python39Packages.mailman-web)
- python38Packages.django-haystack
- python38Packages.hyperkitty
- python38Packages.mailman-web
- python39Packages.django-haystack
- python39Packages.hyperkitty

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/django-haystack/default.nix:26:0:
```
   |
26 |     description = "Modular search for Django";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/django-haystack/default.nix:25:3:
```
   |
25 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 136013` at 86632bc0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- mailman-web (python39Packages.mailman-web)
- python38Packages.django-haystack
- python38Packages.hyperkitty
- python38Packages.mailman-web
- python39Packages.django-haystack
- python39Packages.hyperkitty

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/django-haystack/default.nix:26:0:
```
   |
26 |     description = "Modular search for Django";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/django-haystack/default.nix:25:3:
```
   |
25 |   meta = with lib; {
   |   ^
```
