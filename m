From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pygraphviz: 1.6 -> 1.7
Date: Sun, 14 Feb 2021 03:21:02 +0000
Message-ID: <113040.c778716337@nixpkgs.nixlore.dev>
In-Reply-To: <113040@nixpkgs.nixlore.dev>
References: <113040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113040#issuecomment-778716337
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113040` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

5 packages built:

- python37Packages.cirq
- python37Packages.pygraphviz
- python38Packages.cirq
- python38Packages.pygraphviz
- python39Packages.pygraphviz

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python37Packages.cirq:

Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/cirq/default.nix:6:3:
```
  |
6 | , fetchpatch
  |   ^
```
python38Packages.cirq:

Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/cirq/default.nix:6:3:
```
  |
6 | , fetchpatch
  |   ^
```
