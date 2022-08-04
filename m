From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flare-floss: 1.7.0 -> 2.0.0
Date: Thu, 04 Aug 2022 14:33:45 +0000
Message-ID: <182814.c1205342112@nixpkgs.nixlore.dev>
In-Reply-To: <182814@nixpkgs.nixlore.dev>
References: <182814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182814#issuecomment-1205342112
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 182814` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

5 packages built:

- flare-floss
- python310Packages.python-flirt
- python310Packages.viv-utils
- python39Packages.python-flirt
- python39Packages.viv-utils

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python310Packages.viv-utils:

got build log for '/nix/store/9r20qx91pyar6al9qnzalfkfdmirq7bi-python3.10-viv-utils-0.7.5' from 'daemon'
When evaluating attribute ‘python310Packages.viv-utils’:
warning: unused-argument
Unused argument: `types-setuptools`.
Near pkgs/development/python-modules/viv-utils/default.nix:11:3:
```
   |
11 | , types-setuptools
   |   ^
```
python39Packages.viv-utils:

got build log for '/nix/store/0fir09v355par0kzq86rlsld942akj9y-python3.9-viv-utils-0.7.5' from 'daemon'
When evaluating attribute ‘python39Packages.viv-utils’:
warning: unused-argument
Unused argument: `types-setuptools`.
Near pkgs/development/python-modules/viv-utils/default.nix:11:3:
```
   |
11 | , types-setuptools
   |   ^
```
