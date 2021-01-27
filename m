From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.isbnlib: 3.10.5 -> 3.10.6
Date: Wed, 27 Jan 2021 15:39:08 +0000
Message-ID: <110925.c768371685@nixpkgs.nixlore.dev>
In-Reply-To: <110925@nixpkgs.nixlore.dev>
References: <110925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110925#issuecomment-768371685
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 110925` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

6 packages built:

- papis (python38Packages.papis)
- python37Packages.isbnlib
- python37Packages.papis
- python38Packages.isbnlib
- python39Packages.isbnlib
- python39Packages.papis

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

papis:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'lxml<=4.3.5' doesn't match anything in file 'setup.py'
substituteStream(): WARNING: pattern 'python-slugify>=1.2.6,<4' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

python37Packages.papis:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'lxml<=4.3.5' doesn't match anything in file 'setup.py'
substituteStream(): WARNING: pattern 'python-slugify>=1.2.6,<4' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

python39Packages.papis:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'lxml<=4.3.5' doesn't match anything in file 'setup.py'
substituteStream(): WARNING: pattern 'python-slugify>=1.2.6,<4' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.
