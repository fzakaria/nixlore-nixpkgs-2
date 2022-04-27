From: "armijnhemel" <armijnhemel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: coccinelle 1.1.1
Date: Wed, 27 Apr 2022 18:41:59 +0000
Message-ID: <170658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170658
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Checklist

- [X] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [X] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name:

current version: 1.1.0
desired version: 1.1.1

###### Notify maintainers

maintainers:

@thoughtpolice

###### Note for maintainers

Please tag this issue in your PR.

The version number displayed in `spatch --version` needs to be checked. In the current version I see this:
```
$ spatch --version
spatch version 1.0.8-00205-gd3d29c86 compiled with OCaml version 4.13.1
Flags passed to the configure script: --disable-dependency-tracking --prefix=/nix/store/5dp4a9070yvywskk7xqcxm3x45h6xigj-coccinelle-1.1.0
```
It seems that `cvehound` uses this output to verify the version of `spatch` that it needs.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/170658
