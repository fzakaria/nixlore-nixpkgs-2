From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gambit: refactor
Date: Fri, 19 Feb 2021 18:00:29 +0000
Message-ID: <113405.c782239651@nixpkgs.nixlore.dev>
In-Reply-To: <113405@nixpkgs.nixlore.dev>
References: <113405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113405#issuecomment-782239651
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113405` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

4 packages built:

- gambit
- gambit-unstable
- gerbil
- gerbil-unstable

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

gambit-unstable:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern '/usr/local/opt/openssl@1.1' doesn't match anything in file 'config.status'
```
Please check the offending substituteInPlace for typos or changes in source.

gambit:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern '/usr/local/opt/openssl@1.1' doesn't match anything in file 'config.status'
```
Please check the offending substituteInPlace for typos or changes in source.

gerbil-unstable:

Unused argument: `bash`.
Near pkgs/development/compilers/gerbil/build.nix:1:36:
```
  |
1 | { pkgs, gccStdenv, lib, coreutils, bash, # makeStaticLibraries,
  |                                    ^
```
gerbil:

Unused argument: `bash`.
Near pkgs/development/compilers/gerbil/build.nix:1:36:
```
  |
1 | { pkgs, gccStdenv, lib, coreutils, bash, # makeStaticLibraries,
  |                                    ^
```
