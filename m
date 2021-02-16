From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fonttools: 4.19.1 -> 4.20.0
Date: Tue, 16 Feb 2021 21:23:11 +0000
Message-ID: <113215.c780126234@nixpkgs.nixlore.dev>
In-Reply-To: <113215@nixpkgs.nixlore.dev>
References: <113215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113215#issuecomment-780126234
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113215` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

2 packages marked as broken and skipped:

- gscan2pdf
- odpdown

39 packages built:

- noto-fonts-emoji
- python37Packages.afdko
- python37Packages.booleanoperations
- python37Packages.defcon
- python37Packages.fontmath
- python37Packages.fontparts
- python37Packages.fontpens
- python37Packages.fonttools
- python37Packages.mutatormath
- python37Packages.nototools
- python37Packages.psautohint
- python37Packages.ufoprocessor
- python38Packages.afdko
- python38Packages.booleanoperations
- python38Packages.defcon
- python38Packages.fontmath
- python38Packages.fontparts
- python38Packages.fontpens
- python38Packages.fonttools
- python38Packages.mutatormath
- python38Packages.nototools
- python38Packages.psautohint
- python38Packages.ufoprocessor
- python39Packages.afdko
- python39Packages.booleanoperations
- python39Packages.defcon
- python39Packages.fontmath
- python39Packages.fontparts
- python39Packages.fontpens
- python39Packages.fonttools
- python39Packages.mutatormath
- python39Packages.nototools
- python39Packages.psautohint
- python39Packages.ufoprocessor
- rictydiminished-with-firacode
- scfbuild
- visidata
- xits-math
- xquartz

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

xquartz:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern '@FONTCONFIG_FILE@' doesn't match anything in file '/nix/store/1wpdvsb6n2k3dcw984x86mm98rblw4ry-xquartz-1.18.4/etc/X11/xinit/xinitrc'
```
Please check the offending substituteInPlace for typos or changes in source.
