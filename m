From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slither-analyzer: 0.7.0 -> 0.7.1
Date: Tue, 27 Apr 2021 10:51:36 +0000
Message-ID: <120845.c827510949@nixpkgs.nixlore.dev>
In-Reply-To: <120845@nixpkgs.nixlore.dev>
References: <120845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120845#issuecomment-827510949
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120845` at 204e1edf run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- slither-analyzer (python38Packages.slither-analyzer)
- python39Packages.slither-analyzer

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/slither-analyzer/default.nix:44:0:
```
   |
44 |     description = "Static Analyzer for Solidity";
   | ^
```
