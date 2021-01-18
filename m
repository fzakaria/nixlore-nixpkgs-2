From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-language-server: do not propagate flake8
Date: Mon, 18 Jan 2021 22:41:54 +0000
Message-ID: <109501.c762500517@nixpkgs.nixlore.dev>
In-Reply-To: <109501@nixpkgs.nixlore.dev>
References: <109501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109501#issuecomment-762500517
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 109501` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build and are new build failures:

- python37Packages.spyder: log https://termbin.com/ycla <https://termbin.com/ycla>
- spyder: log https://termbin.com/98fi <https://termbin.com/98fi>
- (python38Packages.spyder): log was empty

10 packages built:

- python37Packages.pyls-black
- python37Packages.pyls-isort
- python37Packages.pyls-mypy
- python37Packages.pyls-spyder
- python37Packages.python-language-server
- python38Packages.pyls-black
- python38Packages.pyls-isort
- python38Packages.pyls-mypy
- python38Packages.pyls-spyder
- python38Packages.python-language-server

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python37Packages.spyder:

Please consider this feature to be alpha.

A substituteInPlace with an unused --replace got detected:
```
substituteStream(): WARNING: pattern 'jedi==0.17.1' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

spyder:

Please consider this feature to be alpha.

A substituteInPlace with an unused --replace got detected:
```
substituteStream(): WARNING: pattern 'jedi==0.17.1' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.
