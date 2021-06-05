From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyls-black: 0.4.6 -> 0.4.7
Date: Sat, 05 Jun 2021 07:51:37 +0000
Message-ID: <125759.c855201264@nixpkgs.nixlore.dev>
In-Reply-To: <125759@nixpkgs.nixlore.dev>
References: <125759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125759#issuecomment-855201264
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125759` at efda027a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.pyls-black
- spyder (python38Packages.spyder)

  1 suggestion:

- warning: python-explicit-check-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-explicit-check-phase.md>

Consider using `pytestCheckHook` in `checkInputs` rather than `checkPhase = "pytest";`.

Near pkgs/development/python-modules/pyls-black/default.nix:18:3:
```
   |
18 |   checkPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 125759` at 9f33e641 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.pyls-black
- spyder (python38Packages.spyder)
