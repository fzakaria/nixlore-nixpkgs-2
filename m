From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.pex: 2.1.42 -> 2.1.45
Date: Sat, 21 Aug 2021 05:29:40 +0000
Message-ID: <134907.c903062004@nixpkgs.nixlore.dev>
In-Reply-To: <134907@nixpkgs.nixlore.dev>
References: <134907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134907#issuecomment-903062004
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134907` at 6e9e8357 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.pex
- python39Packages.pex

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/pex/default.nix:22:0:
```
   |
22 |     description = "A library and tool for generating .pex (Python EXecutable) files";
   | ^
```
--------

Result of `nixpkgs-review pr 134907` at 6e9e8357 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.pex
- python39Packages.pex

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/pex/default.nix:22:0:
```
   |
22 |     description = "A library and tool for generating .pex (Python EXecutable) files";
   | ^
```
