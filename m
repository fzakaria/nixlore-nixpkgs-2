From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] patroni: 1.6.5 -> 2.0.1
Date: Wed, 03 Feb 2021 16:51:18 +0000
Message-ID: <111720.c772656578@nixpkgs.nixlore.dev>
In-Reply-To: <111720@nixpkgs.nixlore.dev>
References: <111720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111720#issuecomment-772656578
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 111720` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

4 packages built:

- patroni
- python37Packages.pysyncobj
- python38Packages.pysyncobj
- python39Packages.pysyncobj

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

patroni:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'cdiff' doesn't match anything in file 'requirements.txt'
substituteStream(): WARNING: pattern 'cdiff' doesn't match anything in file 'tests/test_ctl.py'
```
Please check the offending substituteInPlace for typos or changes in source.
