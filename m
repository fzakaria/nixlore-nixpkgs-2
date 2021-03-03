From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.afdko: 3.5.1 -> 3.6.2
Date: Wed, 03 Mar 2021 12:51:52 +0000
Message-ID: <114833.c789692779@nixpkgs.nixlore.dev>
In-Reply-To: <114833@nixpkgs.nixlore.dev>
References: <114833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114833#issuecomment-789692779
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 114833` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

6 packages built:

- noto-fonts-emoji
- python37Packages.afdko
- python37Packages.nototools
- python38Packages.afdko
- python38Packages.nototools
- twitter-color-emoji

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

noto-fonts-emoji:

warning: unused-argument
Unused argument: `optipng`.
Near pkgs/data/fonts/noto-fonts/default.nix:7:3:
```
  |
7 | , optipng
  |   ^
```
