From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.screed: init at 1.1.1
Date: Fri, 23 Dec 2022 10:42:58 +0000
Message-ID: <205878.c1363837586@nixpkgs.nixlore.dev>
In-Reply-To: <205878@nixpkgs.nixlore.dev>
References: <205878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205878#issuecomment-1363837586
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 205878` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

3 packages built:

- darwin.builder
- python310Packages.screed
- python39Packages.screed

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

darwin.builder:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

got build log for '/nix/store/gw4rfijvpiibclp108v6rjfbg4d2fs95-create-builder' from 'daemon'
When evaluating attribute ‘darwin.builder’:
warning: unused-argument
Unused argument: `paths`.
Near pkgs/build-support/trivial-builders.nix:443:12:
```
    |
443 |          , paths
    |            ^
```
