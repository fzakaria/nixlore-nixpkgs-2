From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bedops: init 2.4.39
Date: Sun, 28 Feb 2021 05:46:38 +0000
Message-ID: <108433.c787400483@nixpkgs.nixlore.dev>
In-Reply-To: <108433@nixpkgs.nixlore.dev>
References: <108433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108433#issuecomment-787400483
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 108433` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- bedops

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

bedops:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern '-static' doesn't match anything in file 'docs/assets/reference/statistics/Makefile'
```
Please check the offending substituteInPlace for typos or changes in source.
