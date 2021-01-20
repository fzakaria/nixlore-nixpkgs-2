From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailspring: 1.7.8 -> 1.8.0
Date: Wed, 20 Jan 2021 12:31:36 +0000
Message-ID: <110135.c763575320@nixpkgs.nixlore.dev>
In-Reply-To: <110135@nixpkgs.nixlore.dev>
References: <110135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110135#issuecomment-763575320
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 110135` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- mailspring

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

mailspring:

Please consider this feature to be alpha.

A substituteInPlace with an unused --replace got detected:
```
substituteStream(): WARNING: pattern 'realpath' doesn't match anything in file '/nix/store/jw6ahx1hkp9mvc8in25y371bqjbbss0m-mailspring-1.8.0/share/mailspring/resources/app.asar.unpacked/mailsync'
```
Please check the offending substituteInPlace for typos or changes in source.
