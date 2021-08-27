From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.scikit-hep-testdata: 0.4.6 -> 0.4.7
Date: Fri, 27 Aug 2021 19:16:31 +0000
Message-ID: <135920.c907421700@nixpkgs.nixlore.dev>
In-Reply-To: <135920@nixpkgs.nixlore.dev>
References: <135920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135920#issuecomment-907421700
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135920` at 6e42019a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.scikit-hep-testdata
- python38Packages.uproot
- python39Packages.scikit-hep-testdata
- python39Packages.uproot

  1 suggestion:

- warning: unused-argument

Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/scikit-hep-testdata/default.nix:8:3:
```
  |
8 | , pytestCheckHook
  |   ^
```
--------

Result of `nixpkgs-review pr 135920` at 6e42019a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.scikit-hep-testdata
- python38Packages.uproot
- python39Packages.scikit-hep-testdata
- python39Packages.uproot

  1 suggestion:

- warning: unused-argument

Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/scikit-hep-testdata/default.nix:8:3:
```
  |
8 | , pytestCheckHook
  |   ^
```
