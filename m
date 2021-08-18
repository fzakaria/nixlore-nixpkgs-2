From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38Packages.django-auth-ldap: 2.4.0 -> 3.0.0
Date: Wed, 18 Aug 2021 13:41:02 +0000
Message-ID: <134654.c901124820@nixpkgs.nixlore.dev>
In-Reply-To: <134654@nixpkgs.nixlore.dev>
References: <134654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134654#issuecomment-901124820
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134654` at 78c8ad1f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.django-auth-ldap
- python39Packages.django-auth-ldap

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/django-auth-ldap/default.nix:24:0:
```
   |
24 |     description = "Django authentication backend that authenticates against an LDAP service";
   | ^
```
--------

Result of `nixpkgs-review pr 134654` at 78c8ad1f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.django-auth-ldap
- python39Packages.django-auth-ldap

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/django-auth-ldap/default.nix:24:0:
```
   |
24 |     description = "Django authentication backend that authenticates against an LDAP service";
   | ^
```
