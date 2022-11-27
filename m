From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkcord4: init at 0.0.6
Date: Sun, 27 Nov 2022 10:50:15 +0000
Message-ID: <200179.c1328219618@nixpkgs.nixlore.dev>
In-Reply-To: <200179@nixpkgs.nixlore.dev>
References: <200179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200179#issuecomment-1328219618
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 200179` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- gtkcord4

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

gtkcord4:

got build log for '/nix/store/k1q8zkd9ni485fwwh2rvy382kmcdnkq3-gtkcord4-0.0.5' from 'daemon'
When evaluating attribute ‘gtkcord4’:
warning: unclear-gpl
`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/gtkcord4/default.nix:48:5:
```
   |
48 |     license = licenses.gpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
