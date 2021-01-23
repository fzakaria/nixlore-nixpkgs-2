From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitkraken: 7.4.1 -> 7.5.0
Date: Sat, 23 Jan 2021 18:36:27 +0000
Message-ID: <110561.c766157947@nixpkgs.nixlore.dev>
In-Reply-To: <110561@nixpkgs.nixlore.dev>
References: <110561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110561#issuecomment-766157947
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 110561` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- gitkraken

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

gitkraken:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern '/nix/store/cyfdlhp29i2mwngz978aqqxdb8xhi43p-gitkraken-7.5.0/usr/share/gitkraken' doesn't match anything in file '/nix/store/cyfdlhp29i2mwngz978aqqxdb8xhi43p-gitkraken-7.5.0/share/applications/gitkraken.desktop'
```
Please check the offending substituteInPlace for typos or changes in source.
