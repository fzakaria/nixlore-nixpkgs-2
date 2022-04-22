From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] storm: switch to python3
Date: Fri, 22 Apr 2022 12:54:25 +0000
Message-ID: <169669.c1106485836@nixpkgs.nixlore.dev>
In-Reply-To: <169669@nixpkgs.nixlore.dev>
References: <169669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169669#issuecomment-1106485836
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 169669` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- storm

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

storm:

got build log for '/nix/store/k07i6bx66q4pkl0kxchwmmicn5sm7bh1-apache-storm-2.3.0' from 'daemon'
When evaluating attribute ‘storm’:
warning: fixup-phase
`fixupPhase` should not be overridden, use `postFixup` instead.

Near pkgs/servers/computing/storm/default.nix:30:3:
```
   |
30 |   fixupPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/fixup-phase.md
