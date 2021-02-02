From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libkeyfinder: 2.1 -> 2.2.4
Date: Tue, 02 Feb 2021 12:17:45 +0000
Message-ID: <111633.c771596159@nixpkgs.nixlore.dev>
In-Reply-To: <111633@nixpkgs.nixlore.dev>
References: <111633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111633#issuecomment-771596159
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 111633` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

4 packages built:

- beets
- keyfinder
- keyfinder-cli
- libkeyfinder

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

keyfinder:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'keyfinder.0' doesn't match anything in file 'is_KeyFinder.pro'
```
Please check the offending substituteInPlace for typos or changes in source.
