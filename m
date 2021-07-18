From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.requests-futures: init at 1.0.0
Date: Sun, 18 Jul 2021 10:41:14 +0000
Message-ID: <130535.c882036027@nixpkgs.nixlore.dev>
In-Reply-To: <130535@nixpkgs.nixlore.dev>
References: <130535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130535#issuecomment-882036027
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130535` at 34dc207b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.requests-futures
- python39Packages.requests-futures

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/requests-futures/default.nix:20:0:
```
   |
20 |     description = "Asynchronous Python HTTP Requests for Humans using Futures";
   | ^
```
- warning: python-imports-check-typo <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-imports-check-typo.md>

A likely typo in the `pythonImportCheck` argument was found. Did you mean `pythonImportsCheck`?

Near pkgs/development/python-modules/requests-futures/default.nix:17:3:
```
   |
17 |   pythonImportCheck = [ "requests_futures" ];
   |   ^
```
--------

Result of `nixpkgs-review pr 130535` at 5906283a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.requests-futures
- python39Packages.requests-futures
