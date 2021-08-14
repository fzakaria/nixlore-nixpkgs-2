From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.django-webpack-loader: 0.7.0 -> 1.1.0
Date: Sat, 14 Aug 2021 08:30:19 +0000
Message-ID: <133813.c898865051@nixpkgs.nixlore.dev>
In-Reply-To: <133813@nixpkgs.nixlore.dev>
References: <133813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133813#issuecomment-898865051
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133813` at 9f5e5e65 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.django-webpack-loader
- python39Packages.django-webpack-loader

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/django-webpack-loader/default.nix:16:0:
```
   |
16 |     description = "Use webpack to generate your static bundles";
   | ^
```
--------

Result of `nixpkgs-review pr 133813` at 9f5e5e65 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.django-webpack-loader
- python39Packages.django-webpack-loader

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/django-webpack-loader/default.nix:16:0:
```
   |
16 |     description = "Use webpack to generate your static bundles";
   | ^
```
