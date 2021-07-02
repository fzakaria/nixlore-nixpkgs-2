From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mip: init at 1.13.0
Date: Fri, 02 Jul 2021 06:25:33 +0000
Message-ID: <128896.c872750717@nixpkgs.nixlore.dev>
In-Reply-To: <128896@nixpkgs.nixlore.dev>
References: <128896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128896#issuecomment-872750717
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128896` at 550444d9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.mip
- python39Packages.mip

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/mip/default.nix:26:0:
```
   |
26 |     description = "Collection of tools for Mixed-Integer Linear programs";
   | ^
```
--------

Result of `nixpkgs-review pr 128896` at 550444d9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.mip
- python39Packages.mip

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/mip/default.nix:26:0:
```
   |
26 |     description = "Collection of tools for Mixed-Integer Linear programs";
   | ^
```
