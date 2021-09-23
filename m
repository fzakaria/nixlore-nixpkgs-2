From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.django_environ: 0.5.0 -> 0.7.0
Date: Thu, 23 Sep 2021 14:33:41 +0000
Message-ID: <139167.c925873564@nixpkgs.nixlore.dev>
In-Reply-To: <139167@nixpkgs.nixlore.dev>
References: <139167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139167#issuecomment-925873564
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139167` at bf8d4178 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.django_environ
- python38Packages.django_guardian
- python39Packages.django_environ
- python39Packages.django_guardian

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/django_environ/default.nix:21:3:
```
   |
21 |   meta = with lib; {
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/django_environ/default.nix:22:0:
```
   |
22 |     description = "Utilize environment variables to configure your Django application";
   | ^
```
--------

Result of `nixpkgs-review pr 139167` at bf8d4178 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.django_environ
- python38Packages.django_guardian
- python39Packages.django_environ
- python39Packages.django_guardian

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/django_environ/default.nix:21:3:
```
   |
21 |   meta = with lib; {
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/django_environ/default.nix:22:0:
```
   |
22 |     description = "Utilize environment variables to configure your Django application";
   | ^
```
