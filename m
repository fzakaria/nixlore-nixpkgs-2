From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cqrlog: init at 2.5.2
Date: Wed, 17 Feb 2021 15:02:55 +0000
Message-ID: <113228.c780616645@nixpkgs.nixlore.dev>
In-Reply-To: <113228@nixpkgs.nixlore.dev>
References: <113228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113228#issuecomment-780616645
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113228` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- cqrlog

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

cqrlog:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern '/usr/bin/mysqld_safe' doesn't match anything in file 'src/dData.pas'
```
Please check the offending substituteInPlace for typos or changes in source.

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/radio/cqrlog/default.nix:33:15:
```
   |
33 |   patches = [ ./fix-makefile-lazarusdir.patch ];
   |               ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
