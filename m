From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: Add man and info outputs
Date: Wed, 09 Jun 2021 12:32:05 +0000
Message-ID: <125337.c857654443@nixpkgs.nixlore.dev>
In-Reply-To: <125337@nixpkgs.nixlore.dev>
References: <125337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125337#issuecomment-857654443
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 125337` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

6 packages built:

- cmakeCurses
- cmakeWithGui
- gromacs
- gromacsDouble
- gromacsDoubleMpi
- gromacsMpi

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

cmakeCurses:

An unsuitable usage of meta.homepage got detected.
Please replace it with the actual URL to not accidentially break things when the homepage gets updated.
