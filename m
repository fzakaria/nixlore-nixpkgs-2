From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.{mocket,samsunsgtvws,segments,csvw}: update
Date: Sat, 16 Jan 2021 22:03:15 +0000
Message-ID: <109515.c761686592@nixpkgs.nixlore.dev>
In-Reply-To: <109515@nixpkgs.nixlore.dev>
References: <109515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109515#issuecomment-761686592
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 109515` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

2 packages marked as broken and skipped:

- python39Packages.geoip2
- python39Packages.sopel

22 packages built:

- python37Packages.clldutils
- python37Packages.csvw
- python37Packages.geoip2
- python37Packages.mocket
- python37Packages.phonemizer
- python37Packages.samsungtvws
- python37Packages.segments
- python37Packages.sopel
- python38Packages.clldutils
- python38Packages.csvw
- python38Packages.geoip2
- python38Packages.mocket
- python38Packages.phonemizer
- python38Packages.samsungtvws
- python38Packages.segments
- python38Packages.sopel
- python39Packages.clldutils
- python39Packages.csvw
- python39Packages.mocket
- python39Packages.phonemizer
- python39Packages.samsungtvws
- python39Packages.segments

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python37Packages.mocket:

A substituteInPlace with an unused --replace got detected:
```
substituteStream(): WARNING: pattern 'setup_requires=["pipenv"]' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

python37Packages.samsungtvws:

A substituteInPlace with an unused --replace got detected:
```
substituteStream(): WARNING: pattern 'websocket-client==' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

python38Packages.mocket:

A substituteInPlace with an unused --replace got detected:
```
substituteStream(): WARNING: pattern 'setup_requires=["pipenv"]' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

python38Packages.samsungtvws:

A substituteInPlace with an unused --replace got detected:
```
substituteStream(): WARNING: pattern 'websocket-client==' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

python39Packages.mocket:

A substituteInPlace with an unused --replace got detected:
```
substituteStream(): WARNING: pattern 'setup_requires=["pipenv"]' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

python39Packages.samsungtvws:

A substituteInPlace with an unused --replace got detected:
```
substituteStream(): WARNING: pattern 'websocket-client==' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.
