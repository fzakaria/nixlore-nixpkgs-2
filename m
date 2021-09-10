From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.pex: 2.1.47 -> 2.1.48
Date: Fri, 10 Sep 2021 16:51:11 +0000
Message-ID: <137278.c917053110@nixpkgs.nixlore.dev>
In-Reply-To: <137278@nixpkgs.nixlore.dev>
References: <137278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137278#issuecomment-917053110
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137278` at f15480cb run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

Result of `nixpkgs-review pr 137278` at f15480cb run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
