From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zs-apc-spdu-ctl: init at 0.0.2
Date: Fri, 26 Feb 2021 18:46:26 +0000
Message-ID: <114283.c786827252@nixpkgs.nixlore.dev>
In-Reply-To: <114283@nixpkgs.nixlore.dev>
References: <114283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114283#issuecomment-786827252
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 114283` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages built:

- libowlevelzs
- zs-apc-spdu-ctl

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

libowlevelzs:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'cstdint' doesn't match anything in file 'src/hash.hpp'
```
Please check the offending substituteInPlace for typos or changes in source.
