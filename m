From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pandas: fix scipy coo_matrix test
Date: Sun, 28 Feb 2021 11:28:35 +0000
Message-ID: <114590.c787437101@nixpkgs.nixlore.dev>
In-Reply-To: <114590@nixpkgs.nixlore.dev>
References: <114590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114590#issuecomment-787437101
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 114590` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- python38Packages.pandas

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python38Packages.pandas:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern '['pandas/src/klib', 'pandas/src']' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '['pandas/src/klib', 'pandas/src']' doesn't match anything in file 'setup.py'
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
