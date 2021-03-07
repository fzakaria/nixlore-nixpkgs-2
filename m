From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] natron: 2.1.9 -> 2.3.15
Date: Sun, 07 Mar 2021 01:20:48 +0000
Message-ID: <113314.c792144094@nixpkgs.nixlore.dev>
In-Reply-To: <113314@nixpkgs.nixlore.dev>
References: <113314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113314#issuecomment-792144094
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113314` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- natron

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

natron:

build log of '/nix/store/bh3cydaqcvqgx6lbs2xbxj6hwvgb1f0s-natron-2.3.15' is not available
error: --- Error --- nix
build log of '/nix/store/bh3cydaqcvqgx6lbs2xbxj6hwvgb1f0s-natron-2.3.15' is not available
When evaluating attribute ‘natron’:
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/video/natron/default.nix:135:5:
```
    |
135 |     license = lib.licenses.gpl2;
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
