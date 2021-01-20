From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.apache-airflow: 1.10.5 -> 1.10.14
Date: Wed, 20 Jan 2021 12:01:55 +0000
Message-ID: <106696.c763557351@nixpkgs.nixlore.dev>
In-Reply-To: <106696@nixpkgs.nixlore.dev>
References: <106696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106696#issuecomment-763557351
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 106696` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build and are new build failures:

- apache-airflow: log https://termbin.com/nv3l <https://termbin.com/nv3l>
- (python37Packages.apache-airflow): log was empty
- python38Packages.apache-airflow: log https://termbin.com/acjf <https://termbin.com/acjf>

12 packages built:

- python37Packages.cattrs
- python37Packages.hdfs
- python37Packages.python-nvd3
- python37Packages.sqlalchemy-jsonfield
- python38Packages.cattrs
- python38Packages.hdfs
- python38Packages.python-nvd3
- python38Packages.sqlalchemy-jsonfield
- python39Packages.cattrs
- python39Packages.hdfs
- python39Packages.python-nvd3
- python39Packages.sqlalchemy-jsonfield

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

apache-airflow:

Please consider this feature to be alpha.

A substituteInPlace with an unused --replace got detected:
```
substituteStream(): WARNING: pattern 'jinja2>=2.10.1, <2.11.0' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

python38Packages.apache-airflow:

Please consider this feature to be alpha.

A substituteInPlace with an unused --replace got detected:
```
substituteStream(): WARNING: pattern 'jinja2>=2.10.1, <2.11.0' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.
