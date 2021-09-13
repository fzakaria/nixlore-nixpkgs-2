From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.django_3: 3.2.5 -> 3.2.7
Date: Mon, 13 Sep 2021 06:41:32 +0000
Message-ID: <137615.c917887377@nixpkgs.nixlore.dev>
In-Reply-To: <137615@nixpkgs.nixlore.dev>
References: <137615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137615#issuecomment-917887377
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137615` at e951c821 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- etebase-server (python38Packages.etebase-server ,python39Packages.etebase-server)
- paperless-ng
- python38Packages.django_3
- python39Packages.django_3

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/django/3.nix:43:0:
```
   |
43 |     description = "A high-level Python Web framework";
   | ^
```
--------

Result of `nixpkgs-review pr 137615` at e951c821 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- etebase-server (python38Packages.etebase-server ,python39Packages.etebase-server)
- paperless-ng
- python38Packages.django_3
- python39Packages.django_3

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/django/3.nix:43:0:
```
   |
43 |     description = "A high-level Python Web framework";
   | ^
```
