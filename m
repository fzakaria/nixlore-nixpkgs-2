From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.foxdot: 0.8.11 -> 0.8.12
Date: Sat, 05 Jun 2021 06:58:33 +0000
Message-ID: <125758.c855195614@nixpkgs.nixlore.dev>
In-Reply-To: <125758@nixpkgs.nixlore.dev>
References: <125758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125758#issuecomment-855195614
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125758` at bc618b94 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.foxdot
- python39Packages.foxdot

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/foxdot/default.nix:18:0:
```
   |
18 |     description = "Live coding music with SuperCollider";
   | ^
```
