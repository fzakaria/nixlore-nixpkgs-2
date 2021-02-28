From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Indilib: add support for third party drivers
Date: Sun, 28 Feb 2021 11:28:17 +0000
Message-ID: <114586.c787437062@nixpkgs.nixlore.dev>
In-Reply-To: <114586@nixpkgs.nixlore.dev>
References: <114586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114586#issuecomment-787437062
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 114586` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

5 packages built:

- indi-3rdparty
- indi-full
- indilib
- kstars
- phd2

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

indi-full:

warning: unused-argument
Unused argument: `paths`.
Near pkgs/build-support/trivial-builders.nix:284:12:
```
    |
284 |          , paths
    |            ^
```
