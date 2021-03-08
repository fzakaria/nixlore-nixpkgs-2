From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oranchelo-icon-theme: init at 0.8.0.1
Date: Mon, 08 Mar 2021 01:10:54 +0000
Message-ID: <115374.c792397382@nixpkgs.nixlore.dev>
In-Reply-To: <115374@nixpkgs.nixlore.dev>
References: <115374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115374#issuecomment-792397382
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 115374` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- oranchelo-icon-theme

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

oranchelo-icon-theme:

warning: unclear-gpl
`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/data/icons/oranchelo-icon-theme/default.nix:33:5:
```
   |
33 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
