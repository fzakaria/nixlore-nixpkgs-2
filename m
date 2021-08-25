From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.pex: 2.1.45 -> 2.1.46
Date: Wed, 25 Aug 2021 08:49:56 +0000
Message-ID: <135567.c905309599@nixpkgs.nixlore.dev>
In-Reply-To: <135567@nixpkgs.nixlore.dev>
References: <135567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135567#issuecomment-905309599
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135567` at 5dda093d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

Result of `nixpkgs-review pr 135567` at 5dda093d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
