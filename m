From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38Packages.ledgerblue: 0.1.37 -> 0.1.38
Date: Tue, 14 Sep 2021 05:36:24 +0000
Message-ID: <137747.c918819967@nixpkgs.nixlore.dev>
In-Reply-To: <137747@nixpkgs.nixlore.dev>
References: <137747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137747#issuecomment-918819967
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137747` at 46dc4188 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- ledger_agent (python39Packages.ledger_agent)
- python38Packages.ledger_agent
- python38Packages.ledgerblue
- python39Packages.ledgerblue

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/ledgerblue/default.nix:23:0:
```
   |
23 |     description = "Python library to communicate with Ledger Blue/Nano S";
   | ^
```
--------

Result of `nixpkgs-review pr 137747` at 46dc4188 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- ledger_agent (python39Packages.ledger_agent)
- python38Packages.ledger_agent
- python38Packages.ledgerblue
- python39Packages.ledgerblue

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/ledgerblue/default.nix:23:0:
```
   |
23 |     description = "Python library to communicate with Ledger Blue/Nano S";
   | ^
```
