From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashrom: Drop unneeded dependencies
Date: Sun, 30 Oct 2022 09:48:45 +0000
Message-ID: <198546.c1296191754@nixpkgs.nixlore.dev>
In-Reply-To: <198546@nixpkgs.nixlore.dev>
References: <198546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198546#issuecomment-1296191754
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 198546` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- flashrom

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

flashrom:

got build log for '/nix/store/2b5a6r9lkdp6c988l5sms9li15zyf76a-flashrom-1.2' from 'daemon'
When evaluating attribute ‘flashrom’:
warning: unclear-gpl
`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/misc/flashrom/default.nix:60:5:
```
   |
60 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
