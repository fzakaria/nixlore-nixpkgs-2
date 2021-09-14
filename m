From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.ml-collections: init at 0.1.0
Date: Tue, 14 Sep 2021 08:40:44 +0000
Message-ID: <137768.c918940562@nixpkgs.nixlore.dev>
In-Reply-To: <137768@nixpkgs.nixlore.dev>
References: <137768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137768#issuecomment-918940562
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137768` at ec77aeb0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.ml-collections
- python39Packages.ml-collections

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/ml-collections/default.nix:46:0:
```
   |
46 |     description = "ML Collections is a library of Python collections designed for ML usecases.";
   | ^
```
--------

Result of `nixpkgs-review pr 137768` at ec77aeb0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.ml-collections
- python39Packages.ml-collections

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/ml-collections/default.nix:46:0:
```
   |
46 |     description = "ML Collections is a library of Python collections designed for ML usecases.";
   | ^
```
