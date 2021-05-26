From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.beancount: add google-auth dep
Date: Wed, 26 May 2021 11:06:49 +0000
Message-ID: <124482.c848678351@nixpkgs.nixlore.dev>
In-Reply-To: <124482@nixpkgs.nixlore.dev>
References: <124482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124482#issuecomment-848678351
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124482` at 24a369ce run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- beancount (python38Packages.beancount)
- fava
- ledger2beancount
- python38Packages.beancount_docverif
- python39Packages.beancount
- python39Packages.beancount_docverif

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/beancount/default.nix:52:0:
```
   |
52 |     description = "Double-entry bookkeeping computer language";
   | ^
```
--------

Result of `nixpkgs-review pr 124482` at 24a369ce run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- beancount (python38Packages.beancount)
- fava
- ledger2beancount
- python38Packages.beancount_docverif
- python39Packages.beancount
- python39Packages.beancount_docverif

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/beancount/default.nix:52:0:
```
   |
52 |     description = "Double-entry bookkeeping computer language";
   | ^
```
