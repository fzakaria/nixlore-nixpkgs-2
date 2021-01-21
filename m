From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perldevel: 5.33.5 -> 5.33.6, perl-cross: b444794 -> 4c55233
Date: Thu, 21 Jan 2021 15:54:29 +0000
Message-ID: <110321.c764741468@nixpkgs.nixlore.dev>
In-Reply-To: <110321@nixpkgs.nixlore.dev>
References: <110321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110321#issuecomment-764741468
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 110321` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- perldevel

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

perldevel:

Please consider this feature to be alpha.

A substituteInPlace with an unused --replace got detected:
```
substituteStream(): WARNING: pattern '/nix/store/fr5gpdf3m2nqq6g3v6x1vvgi7cg6px8b-gcc-wrapper-10.2.0' doesn't match anything in file '/nix/store/3j4y5pc2h4dfxrjwjpcv85m7g4m95ims-perl-5.33.6/lib/perl5/5.33.6/x86_64-linux-thread-multi/Config_heavy.pl'
substituteStream(): WARNING: pattern '/nix/store/ki7ddibjp6xbdjgjgdqwar9ivhn6b9pb-perl-5.33.6-man' doesn't match anything in file '/nix/store/3j4y5pc2h4dfxrjwjpcv85m7g4m95ims-perl-5.33.6/lib/perl5/5.33.6/x86_64-linux-thread-multi/Config_heavy.pl'
```
Please check the offending substituteInPlace for typos or changes in source.
