From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-snappy: 0.5.4 -> 0.6.0
Date: Fri, 05 Feb 2021 17:54:17 +0000
Message-ID: <112052.c774188506@nixpkgs.nixlore.dev>
In-Reply-To: <112052@nixpkgs.nixlore.dev>
References: <112052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112052#issuecomment-774188506
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 112052` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build and are new build failures:

- python37Packages.intake: log https://termbin.com/lktf5 <https://termbin.com/lktf5>
- python38Packages.intake: log https://termbin.com/32g0e <https://termbin.com/32g0e>

7 packages built:

- python37Packages.datashader
- python37Packages.fastparquet
- python37Packages.python-snappy
- python38Packages.datashader
- python38Packages.fastparquet
- python38Packages.python-snappy
- python39Packages.python-snappy

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python37Packages.datashader:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern ''numba >=0.37.0,<0.49'' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

python38Packages.datashader:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern ''numba >=0.37.0,<0.49'' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.
