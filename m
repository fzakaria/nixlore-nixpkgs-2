From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-isns: 0.99 -> 0.100
Date: Thu, 28 Jan 2021 17:19:52 +0000
Message-ID: <111009.c769242637@nixpkgs.nixlore.dev>
In-Reply-To: <111009@nixpkgs.nixlore.dev>
References: <111009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111009#issuecomment-769242637
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 111009` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages built:

- open-isns
- openiscsi

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

openiscsi:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern '/sbin' doesn't match anything in file '/nix/store/j7nr2xfsay6s8kzf7gkdbi61a8vg1wqs-open-iscsi-2.1.3/lib/systemd/system/iscsid.socket'
substituteStream(): WARNING: pattern '/sbin' doesn't match anything in file '/nix/store/j7nr2xfsay6s8kzf7gkdbi61a8vg1wqs-open-iscsi-2.1.3/lib/systemd/system/iscsiuio.socket'
```
Please check the offending substituteInPlace for typos or changes in source.
