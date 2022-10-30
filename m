From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: 3.3.0 -> 3.3.1
Date: Sun, 30 Oct 2022 12:50:23 +0000
Message-ID: <198539.c1296251049@nixpkgs.nixlore.dev>
In-Reply-To: <198539@nixpkgs.nixlore.dev>
References: <198539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198539#issuecomment-1296251049
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 198539` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

4 packages built:

- blender
- blender-hip
- python310Packages.bpycv
- python39Packages.bpycv

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python310Packages.bpycv:

got build log for '/nix/store/fyinw5n7414wg8kql6amyixivvdr20lj-python3.10-bpycv-0.2.43' from 'daemon'
When evaluating attribute ‘python310Packages.bpycv’:
warning: unused-argument
Unused argument: `fetchurl`.
Near pkgs/development/python-modules/bpycv/default.nix:5:3:
```
  |
5 | , fetchurl
  |   ^
```
warning: unused-argument
Unused argument: `writeText`.
Near pkgs/development/python-modules/bpycv/default.nix:6:3:
```
  |
6 | , writeText
  |   ^
```
python39Packages.bpycv:

got build log for '/nix/store/7xygi865wjz5ndaxk8lz8874halrpbm1-python3.9-bpycv-0.2.43' from 'daemon'
When evaluating attribute ‘python39Packages.bpycv’:
warning: unused-argument
Unused argument: `fetchurl`.
Near pkgs/development/python-modules/bpycv/default.nix:5:3:
```
  |
5 | , fetchurl
  |   ^
```
warning: unused-argument
Unused argument: `writeText`.
Near pkgs/development/python-modules/bpycv/default.nix:6:3:
```
  |
6 | , writeText
  |   ^
```
