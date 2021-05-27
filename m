From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.uproot: init at 4.0.8
Date: Thu, 27 May 2021 00:32:49 +0000
Message-ID: <124557.c849211763@nixpkgs.nixlore.dev>
In-Reply-To: <124557@nixpkgs.nixlore.dev>
References: <124557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124557#issuecomment-849211763
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124557` at e5ecf524 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- python38Packages.scikit-hep-testdata
- python38Packages.uproot
- python39Packages.scikit-hep-testdata

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/scikit-hep-testdata/default.nix:48:0:
```
   |
48 |     description = "A common package to provide example files (e.g., ROOT) for testing and developing packages against.";
   | ^
```
--------

Result of `nixpkgs-review pr 124557` at e5ecf524 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- python38Packages.scikit-hep-testdata
- python38Packages.uproot
- python39Packages.scikit-hep-testdata

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/scikit-hep-testdata/default.nix:48:0:
```
   |
48 |     description = "A common package to provide example files (e.g., ROOT) for testing and developing packages against.";
   | ^
```
