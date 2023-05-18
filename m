From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pysam: 0.20.0 -> 0.21.0
Date: Thu, 18 May 2023 21:33:54 +0000
Message-ID: <232583.c1553675734@nixpkgs.nixlore.dev>
In-Reply-To: <232583@nixpkgs.nixlore.dev>
References: <232583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232583#issuecomment-1553675734
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 232583` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build and already failed to build on hydra master:

- python310Packages.cnvkit: log was empty
- python311Packages.cnvkit: log was empty

  6 packages failed to build and are new build failures:

- deeptools: plain log <https://termbin.com/zho8>
- deeptools.dist: plain log <https://termbin.com/hbcx9>
- python310Packages.cnvkit.dist: log was empty
- python311Packages.cnvkit.dist: log was empty
- truvari: plain log <https://termbin.com/g74d>
- truvari.dist: plain log <https://termbin.com/hrjy>

10 packages built:

- python310Packages.htseq
- python310Packages.htseq.dist
- python310Packages.pysam
- python310Packages.pysam.dist
- python311Packages.htseq
- python311Packages.htseq.dist
- python311Packages.pysam
- python311Packages.pysam.dist
- tebreak
- tebreak.dist

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python310Packages.cnvkit.dist:

warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/cnvkit/default.nix:3:3:
```
  |
3 | , fetchpatch
  |   ^
```
python310Packages.cnvkit:

warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/cnvkit/default.nix:3:3:
```
  |
3 | , fetchpatch
  |   ^
```
python311Packages.cnvkit.dist:

warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/cnvkit/default.nix:3:3:
```
  |
3 | , fetchpatch
  |   ^
```
python311Packages.cnvkit:

warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/cnvkit/default.nix:3:3:
```
  |
3 | , fetchpatch
  |   ^
```
