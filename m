From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.python-prctl: disabled tests causing build failure
Date: Sun, 21 Mar 2021 04:14:47 +0000
Message-ID: <106875.c803509380@nixpkgs.nixlore.dev>
In-Reply-To: <106875@nixpkgs.nixlore.dev>
References: <106875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106875#issuecomment-803509380
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 106875` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

3 packages built:

- python37Packages.python-prctl
- python38Packages.python-prctl
- python39Packages.python-prctl

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python37Packages.python-prctl:

warning: unclear-gpl
`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/python-prctl/default.nix:39:5:
```
   |
39 |     license = lib.licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
