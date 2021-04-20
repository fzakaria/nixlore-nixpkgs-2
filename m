From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.pkgs.qiling: init at 1.2.3
Date: Tue, 20 Apr 2021 23:34:07 +0000
Message-ID: <120006.c823666922@nixpkgs.nixlore.dev>
In-Reply-To: <120006@nixpkgs.nixlore.dev>
References: <120006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120006#issuecomment-823666922
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120006` at 81511c97 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.python-registry
- python38Packages.qiling
- python39Packages.python-registry
- python39Packages.qiling

  2 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/python-registry/default.nix:22:0:
```
   |
22 |     description = "Pure Python parser for Windows Registry hives";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/qiling/default.nix:36:0:
```
   |
36 |     description = "Qiling Advanced Binary Emulation Framework";
   | ^
```
--------

Result of `nixpkgs-review pr 120006` at 81511c97 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.qiling <https://gist.github.com/ea318e37c44955ef011573119af01073>
- python39Packages.qiling <https://gist.github.com/9dee6302d8bd88d8a0837c6a2e667d25>

  2 packages built successfully:

- python38Packages.python-registry
- python39Packages.python-registry

  2 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/python-registry/default.nix:22:0:
```
   |
22 |     description = "Pure Python parser for Windows Registry hives";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/qiling/default.nix:36:0:
```
   |
36 |     description = "Qiling Advanced Binary Emulation Framework";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
