From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ff2mpv: init at 4.0.0
Date: Sun, 01 May 2022 14:28:17 +0000
Message-ID: <166581.c1114253063@nixpkgs.nixlore.dev>
In-Reply-To: <166581@nixpkgs.nixlore.dev>
References: <166581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166581#issuecomment-1114253063
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 166581` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- ff2mpv

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

ff2mpv:

got build log for '/nix/store/vjrdifwdwcmkk4g5hvh1pjzss4y23amp-ff2mpv-4.0.0' from 'daemon'
When evaluating attribute ‘ff2mpv’:
warning: patch-phase
`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/applications/misc/ff2mpv/default.nix:16:3:
```
   |
16 |   patchPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md
