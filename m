From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] procps-ng: cleanup, format, remove ? null from inputs
Date: Thu, 18 Mar 2021 12:44:27 +0000
Message-ID: <116676.c801895148@nixpkgs.nixlore.dev>
In-Reply-To: <116676@nixpkgs.nixlore.dev>
References: <116676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116676#issuecomment-801895148
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 116676` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- procps-ng

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

procps-ng:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/procps-ng/default.nix:64:5:
```
   |
64 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
