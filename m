From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djangorestframework-jwt: fix build error
Date: Wed, 28 Apr 2021 00:14:53 +0000
Message-ID: <120957.c828045123@nixpkgs.nixlore.dev>
In-Reply-To: <120957@nixpkgs.nixlore.dev>
References: <120957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120957#issuecomment-828045123
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120957` at 1c4234f3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.djangorestframework-jwt
- python39Packages.djangorestframework-jwt

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/djangorestframework-jwt/default.nix:37:0:
```
   |
37 |     description = "JSON Web Token Authentication support for Django REST Framework";
   | ^
```
--------

Result of `nixpkgs-review pr 120957` at 1c4234f3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.djangorestframework-jwt
- python39Packages.djangorestframework-jwt

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/djangorestframework-jwt/default.nix:37:0:
```
   |
37 |     description = "JSON Web Token Authentication support for Django REST Framework";
   | ^
```
