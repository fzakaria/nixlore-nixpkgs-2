From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.pymbolic: 2020.1 -> 2021.1
Date: Fri, 20 Aug 2021 11:12:48 +0000
Message-ID: <134810.c902619585@nixpkgs.nixlore.dev>
In-Reply-To: <134810@nixpkgs.nixlore.dev>
References: <134810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134810#issuecomment-902619585
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134810` at 5e3d416d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.loo-py
- python38Packages.pymbolic
- python39Packages.loo-py
- python39Packages.pymbolic

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/pymbolic/default.nix:39:0:
```
   |
39 |     description = "A package for symbolic computation";
   | ^
```
--------

Result of `nixpkgs-review pr 134810` at 5e3d416d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.loo-py
- python38Packages.pymbolic
- python39Packages.loo-py
- python39Packages.pymbolic

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/pymbolic/default.nix:39:0:
```
   |
39 |     description = "A package for symbolic computation";
   | ^
```
