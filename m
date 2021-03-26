From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.django_treebeard: 4.4 -> 4.5.1
Date: Fri, 26 Mar 2021 11:36:22 +0000
Message-ID: <117681.c808144219@nixpkgs.nixlore.dev>
In-Reply-To: <117681@nixpkgs.nixlore.dev>
References: <117681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117681#issuecomment-808144219
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117681` at 538a05f8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.django_treebeard
- python39Packages.django_treebeard

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/django_treebeard/default.nix:24:0:
```
   |
24 |     description = "Efficient tree implementations for Django 1.6+";
   | ^
```
--------

Result of `nixpkgs-review pr 117681` at 538a05f8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.django_treebeard
- python39Packages.django_treebeard

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/django_treebeard/default.nix:24:0:
```
   |
24 |     description = "Efficient tree implementations for Django 1.6+";
   | ^
```
