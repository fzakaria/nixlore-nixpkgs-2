From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.hypercorn: init at 0.11.2
Date: Fri, 21 May 2021 16:51:31 +0000
Message-ID: <123905.c846100375@nixpkgs.nixlore.dev>
In-Reply-To: <123905@nixpkgs.nixlore.dev>
References: <123905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123905#issuecomment-846100375
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123905` at eb687747 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.hypercorn
- python39Packages.hypercorn

  1 suggestion:

- warning: python-explicit-check-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-explicit-check-phase.md>

Consider using `pytestCheckHook` in `checkInputs` rather than `checkPhase = "pytest";`.

Near pkgs/development/python-modules/hypercorn/default.nix:40:3:
```
   |
40 |   checkPhase = "pytest";
   |   ^
```
--------

Result of `nixpkgs-review pr 123905` at eb687747 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.hypercorn
- python39Packages.hypercorn

  1 suggestion:

- warning: python-explicit-check-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-explicit-check-phase.md>

Consider using `pytestCheckHook` in `checkInputs` rather than `checkPhase = "pytest";`.

Near pkgs/development/python-modules/hypercorn/default.nix:40:3:
```
   |
40 |   checkPhase = "pytest";
   |   ^
```
