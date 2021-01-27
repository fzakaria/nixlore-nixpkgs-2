From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-ec2-utils: Merge with / replace ec2-utils
Date: Wed, 27 Jan 2021 15:42:17 +0000
Message-ID: <110930.c768373754@nixpkgs.nixlore.dev>
In-Reply-To: <110930@nixpkgs.nixlore.dev>
References: <110930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110930#issuecomment-768373754
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 110930` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- amazon-ec2-utils

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

amazon-ec2-utils:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern '/sbin' doesn't match anything in file '/nix/store/5rgi8b04nzd02mf93h5iymivbh0krhkc-amazon-ec2-utils-1.3/etc/udev/rules.d/60-cdrom_id.rules'
```
Please check the offending substituteInPlace for typos or changes in source.
