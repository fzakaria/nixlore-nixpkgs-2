From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.dvc-objects: 0.19.3 -> 0.20.0
Date: Sun, 21 Aug 2022 11:47:24 +0000
Message-ID: <187518.c1221529623@nixpkgs.nixlore.dev>
In-Reply-To: <187518@nixpkgs.nixlore.dev>
References: <187518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187518#issuecomment-1221529623
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 187518` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build and are new build failures:

- dvc: log was empty
- dvc-with-remotes: log was empty
- python310Packages.dvc-data: plain log <https://termbin.com/dm7c>
- python39Packages.dvc-data: log was empty

2 packages built:

- python310Packages.dvc-objects
- python39Packages.dvc-objects

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

dvc:

warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/applications/version-management/dvc/default.nix:4:3:
```
  |
4 | , fetchpatch
  |   ^
```
dvc-with-remotes:

warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/applications/version-management/dvc/default.nix:4:3:
```
  |
4 | , fetchpatch
  |   ^
```
