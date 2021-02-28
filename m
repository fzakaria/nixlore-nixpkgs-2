From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mons: rewrite xrandr path
Date: Sun, 28 Feb 2021 10:33:34 +0000
Message-ID: <114597.c787430646@nixpkgs.nixlore.dev>
In-Reply-To: <114597@nixpkgs.nixlore.dev>
References: <114597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114597#issuecomment-787430646
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 114597` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- mons

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

mons:

warning: missing-patch-comment
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/misc/mons/default.nix:15:15:
```
   |
15 |   patches = [ ./xrandr.patch ];
   |               ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
