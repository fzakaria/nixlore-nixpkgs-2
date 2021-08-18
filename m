From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38Packages.django_redis: 4.12.1 -> 5.0.0
Date: Wed, 18 Aug 2021 20:46:10 +0000
Message-ID: <134619.c901418992@nixpkgs.nixlore.dev>
In-Reply-To: <134619@nixpkgs.nixlore.dev>
References: <134619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134619#issuecomment-901418992
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134619` at 6e587130 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.django_redis
- python39Packages.django_redis

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/django_redis/default.nix:22:3:
```
   |
22 |   meta = with lib; {
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/django_redis/default.nix:23:0:
```
   |
23 |     description = "Full featured redis cache backend for Django";
   | ^
```
--------

Result of `nixpkgs-review pr 134619` at 6e587130 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.django_redis
- python39Packages.django_redis

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/django_redis/default.nix:23:0:
```
   |
23 |     description = "Full featured redis cache backend for Django";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/django_redis/default.nix:22:3:
```
   |
22 |   meta = with lib; {
   |   ^
```
