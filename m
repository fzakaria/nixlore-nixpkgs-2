From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.zarr: 2.9.4 -> 2.10.0
Date: Thu, 23 Sep 2021 02:56:15 +0000
Message-ID: <139059.c925470707@nixpkgs.nixlore.dev>
In-Reply-To: <139059@nixpkgs.nixlore.dev>
References: <139059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139059#issuecomment-925470707
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139059` at 45bb5f2e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.zarr
- python39Packages.zarr

  1 suggestion:

- warning: python-explicit-check-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-explicit-check-phase.md>

Consider using `pytestCheckHook` in `checkInputs` rather than `checkPhase = "pytest";`.

Near pkgs/development/python-modules/zarr/default.nix:38:3:
```
   |
38 |   checkPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 139059` at 45bb5f2e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.zarr
- python39Packages.zarr

  1 suggestion:

- warning: python-explicit-check-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-explicit-check-phase.md>

Consider using `pytestCheckHook` in `checkInputs` rather than `checkPhase = "pytest";`.

Near pkgs/development/python-modules/zarr/default.nix:38:3:
```
   |
38 |   checkPhase = ''
   |   ^
```
