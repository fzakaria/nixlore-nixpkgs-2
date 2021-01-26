From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unrtf: 0.21.9 -> 0.21.10
Date: Tue, 26 Jan 2021 22:22:18 +0000
Message-ID: <110877.c767866071@nixpkgs.nixlore.dev>
In-Reply-To: <110877@nixpkgs.nixlore.dev>
References: <110877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110877#issuecomment-767866071
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 110877` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages built:

- recoll
- unrtf

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

recoll:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern '"antiword"' doesn't match anything in file '/nix/store/2vrv0mik12filpp6ng0s59p5gmk5yjx9-recoll-1.27.12/share/recoll/filters/abiword.xsl'
substituteStream(): WARNING: pattern '"awk"' doesn't match anything in file '/nix/store/2vrv0mik12filpp6ng0s59p5gmk5yjx9-recoll-1.27.12/share/recoll/filters/abiword.xsl'
substituteStream(): WARNING: pattern '"catppt"' doesn't match anything in file '/nix/store/2vrv0mik12filpp6ng0s59p5gmk5yjx9-recoll-1.27.12/share/recoll/filters/abiword.xsl'
substituteStream(): WARNING: pattern '"djvused"' doesn't match anything in file '/nix/store/2vrv0mik12filpp6ng0s59p5gmk5yjx9-recoll-1.27.12/share/recoll/filters/abiword.xsl'
substituteStream(): WARNING: pattern '"djvutxt"' doesn't match anything in file '/nix/store/2vrv0mik12filpp6ng0s59p5gmk5yjx9-recoll-1.27.12/share/recoll/filters/abiword.xsl'
substituteStream(): WARNING: pattern '"egrep"' doesn't match anything in file '/nix/store/2vrv0mik12filpp6ng0s59p5gmk5yjx9-recoll-1.27.12/share/recoll/filters/abiword.xsl'
substituteStream(): WARNING: pattern '"groff"' doesn't match anything in file '/nix/store/2vrv0mik12filpp6ng0s59p5gmk5yjx9-recoll-1.27.12/share/recoll/filters/abiword.xsl'
substituteStream(): WARNING: pattern '"gunzip"' doesn't match anything in file '/nix/store/2vrv0mik12filpp6ng0s59p5gmk5yjx9-recoll-1.27.12/share/recoll/filters/abiword.xsl'
substituteStream(): WARNING: pattern '"iconv"' doesn't match anything in file '/nix/store/2vrv0mik12filpp6ng0s59p5gmk5yjx9-recoll-1.27.12/share/recoll/filters/abiword.xsl'
substituteStream(): WARNING: pattern '"pdftotext"' doesn't match anything in file '/nix/store/2vrv0mik12filpp6ng0s59p5gmk5yjx9-recoll-1.27.12/share/recoll/filters/abiword.xsl'
substituteStream(): WARNING: pattern '"pstotext"' doesn't match anything in file '/nix/store/2vrv0mik12filpp6ng0s59p5gmk5yjx9-recoll-1.27.12/share/recoll/filters/abiword.xsl'
substituteStream(): WARNING: pattern '"sed"' doesn't match anything in file '/nix/store/2vrv0mik12filpp6ng0s59p5gmk5yjx9-recoll-1.27.12/share/recoll/filters/abiword.xsl'
substituteStream(): WARNING: pattern '"tar"' doesn't match anything in file '/nix/store/2vrv0mik12filpp6ng0s59p5gmk5yjx9-recoll-1.27.12/share/recoll/filters/abiword.xsl'
substituteStream(): WARNING: pattern '"unzip"' doesn't match anything in file '/nix/store/2vrv0mik12filpp6ng0s59p5gmk5yjx9-recoll-1.27.12/share/recoll/filters/abiword.xsl'
substituteStream(): WARNING: pattern '"xls2csv"' doesn't match anything in file '/nix/store/2vrv0mik12filpp6ng0s59p5gmk5yjx9-recoll-1.27.12/share/recoll/filters/abiword.xsl'
substituteStream(): WARNING: pattern '"xsltproc"' doesn't match anything in file '/nix/store/2vrv0mik12filpp6ng0s59p5gmk5yjx9-recoll-1.27.12/share/recoll/filters/abiword.xsl'
substituteStream(): WARNING: pattern '"unrtf"' doesn't match anything in file '/nix/store/2vrv0mik12filpp6ng0s59p5gmk5yjx9-recoll-1.27.12/share/recoll/filters/abiword.xsl'
substituteStream(): WARNING: pattern '"untex"' doesn't match anything in file '/nix/store/2vrv0mik12filpp6ng0s59p5gmk5yjx9-recoll-1.27.12/share/recoll/filters/abiword.xsl'
substituteStream(): WARNING: pattern '"wpd2html"' doesn't match anything in file '/nix/store/2vrv0mik12filpp6ng0s59p5gmk5yjx9-recoll-1.27.12/share/recoll/filters/abiword.xsl'
substituteStream(): WARNING: pattern '/usr/bin/perl' doesn't match anything in file '/nix/store/2vrv0mik12filpp6ng0s59p5gmk5yjx9-recoll-1.27.12/share/recoll/filters/abiword.xsl'
substituteStream(): WARNING: pattern '"antiword"' doesn't match anything in file '/nix/store/2vrv0mik12filpp6ng0s59p5gmk5yjx9-recoll-1.27.12/share/recoll/filters/cmdtalk.py'
substituteStream(): WARNING: pattern '"awk"' doesn't match anything in file '/nix/store/2vrv0mik12filpp6ng0s59p5gmk5yjx9-recoll-1.27.12/share/recoll/filters/cmdtalk.py'
substituteStream(): WARNING: pattern '"catppt"' doesn't match anything in file '/nix/store/2vrv0mik12filpp6ng0s59p5gmk5yjx9-recoll-1.27.12/share/recoll/filters/cmdtalk.py'
substituteStream(): WARNING: pattern '"djvused"' doesn't match anything in file '/nix/store/2vrv0mik12filpp6ng0s59p5gmk5yjx9-recoll-1.27.12/share/recoll/filters/cmdtalk.py'
substituteStream(): WARNING: pattern '"djvutxt"' doesn't match anything in file '/nix/store/2vrv0mik12filpp6ng0s59p5gmk5yjx9-recoll-1.27.12/share/recoll/filters/cmdtalk.py'
substituteStream(): WARNING: pattern '"egrep"' doesn't match anything in file '/nix/store/2vrv0mik12filpp6ng0s59p5gmk5yjx9-recoll-1.27.12/share/recoll/filters/cmdtalk.py'
substituteStream(): WARNING: pattern '"groff"' doesn't match anything in file '/nix/store/2vrv0mik12filpp6ng0s59p5gmk5yjx9-recoll-1.27.12/share/recoll/filters/cmdtalk.py'
substituteStream(): WARNING: pattern '"gunzip"' doesn't match anything in file '/nix/store/2vrv0mik12filpp6ng0s59p5gmk5yjx9-recoll-1.27.12/share/recoll/filters/cmdtalk.py'
substituteStream(): WARNING: pattern '"iconv"' doesn't match anything in file '/nix/store/2vrv0mik12filpp6ng0s59p5gmk5yjx9-recoll-1.27.12/share/recoll/filters/cmdtalk.py'
substituteStream(): WARNING: pattern '"pdftotext"' doesn't match anything in file '/nix/store/2vrv0mik12filpp6ng0s59p5gmk5yjx9-recoll-1.27.12/share/recoll/filters/cmdtalk.py'
substituteStream(): WARNING: pattern '"pstotext"' doesn't match anything in file '/nix/store/2vrv0mik12filpp6ng0s59p5gmk5yjx9-recoll-1.27.12/share/recoll/filters/cmdtalk.py'
substituteStream(): WARNING: pattern '"sed"' doesn't match anything in file '/nix/store/2vrv0mik12filpp6ng0s59p5gmk5yjx9-recoll-1.27.12/share/recoll/filters/cmdtalk.py'
substituteStream(): WARNING: pattern '"tar"' doesn't match anything in file '/nix/store/2vrv0mik12filpp6ng0s59p5gmk5yjx9-recoll-1.27.12/share/recoll/filters/cmdtalk.py'
substituteStream(): WARNING: pattern '"unzip"' doesn't match anything in file '/nix/store/2vrv0mik12filpp6ng0s59p5gmk5yjx9-recoll-1.27.12/share/recoll/filters/cmdtalk.py'
substituteStream(): WARNING: pattern '"xls2csv"' doesn't match anything in file '/nix/store/2vrv0mik12filpp6ng0s59p5gmk5yjx9-recoll-1.27.12/share/recoll/filters/cmdtalk.py'
substituteStream(): WARNING: pattern '"xsltproc"' doesn't match anything in file '/nix/store/2vrv0mik12filpp6ng0s59p5gmk5yjx9-recoll-1.27.12/share/recoll/filters/cmdtalk.py'
substituteStream(): WARNING: pattern '"unrtf"' doesn't match anything in file '/nix/store/2vrv0mik12filpp6ng0s59p5gmk5yjx9-recoll-1.27.12/share/recoll/filters/cmdtalk.py'
...
...
...
substituteStream(): WARNING: pattern '"sed"' doesn't match anything in file '/nix/store/2vrv0mik12filpp6ng0s59p5gmk5yjx9-recoll-1.27.12/share/recoll/filters/xml.xsl'
substituteStream(): WARNING: pattern '"tar"' doesn't match anything in file '/nix/store/2vrv0mik12filpp6ng0s59p5gmk5yjx9-recoll-1.27.12/share/recoll/filters/xml.xsl'
substituteStream(): WARNING: pattern '"unzip"' doesn't match anything in file '/nix/store/2vrv0mik12filpp6ng0s59p5gmk5yjx9-recoll-1.27.12/share/recoll/filters/xml.xsl'
substituteStream(): WARNING: pattern '"xls2csv"' doesn't match anything in file '/nix/store/2vrv0mik12filpp6ng0s59p5gmk5yjx9-recoll-1.27.12/share/recoll/filters/xml.xsl'
substituteStream(): WARNING: pattern '"xsltproc"' doesn't match anything in file '/nix/store/2vrv0mik12filpp6ng0s59p5gmk5yjx9-recoll-1.27.12/share/recoll/filters/xml.xsl'
substituteStream(): WARNING: pattern '"unrtf"' doesn't match anything in file '/nix/store/2vrv0mik12filpp6ng0s59p5gmk5yjx9-recoll-1.27.12/share/recoll/filters/xml.xsl'
substituteStream(): WARNING: pattern '"untex"' doesn't match anything in file '/nix/store/2vrv0mik12filpp6ng0s59p5gmk5yjx9-recoll-1.27.12/share/recoll/filters/xml.xsl'
substituteStream(): WARNING: pattern '"wpd2html"' doesn't match anything in file '/nix/store/2vrv0mik12filpp6ng0s59p5gmk5yjx9-recoll-1.27.12/share/recoll/filters/xml.xsl'
substituteStream(): WARNING: pattern '/usr/bin/perl' doesn't match anything in file '/nix/store/2vrv0mik12filpp6ng0s59p5gmk5yjx9-recoll-1.27.12/share/recoll/filters/xml.xsl'
substituteStream(): WARNING: pattern '"lyx"' doesn't match anything in file '/nix/store/2vrv0mik12filpp6ng0s59p5gmk5yjx9-recoll-1.27.12/share/recoll/filters/xml.xsl'
```
Please check the offending substituteInPlace for typos or changes in source.
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/search/recoll/default.nix:101:5:
```
    |
101 |     license = licenses.gpl2;
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
