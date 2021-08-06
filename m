From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] gnome.caribou: add patch for CVE-2021-3567
Date: Fri, 06 Aug 2021 09:35:15 +0000
Message-ID: <132870.c894136457@nixpkgs.nixlore.dev>
In-Reply-To: <132870@nixpkgs.nixlore.dev>
References: <132870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132870#issuecomment-894136457
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132870` at 712325e1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- cinnamon.cinnamon-common
- cinnamon.cinnamon-gsettings-overrides
- cinnamon.cinnamon-screensaver
- cinnamon.cjs
- gnome.caribou

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/desktops/gnome/core/caribou/default.nix:60:5:
```
   |
60 |     license = licenses.lgpl21;
   |     ^
```
--------

Result of `nixpkgs-review pr 132870` at 712325e1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- cinnamon.cinnamon-common
- cinnamon.cinnamon-screensaver
- cinnamon.cjs
- gnome.caribou
