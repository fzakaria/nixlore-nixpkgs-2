From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.xapps: 2.0.6 -> 2.2.3
Date: Sat, 14 Aug 2021 12:47:48 +0000
Message-ID: <133928.c898890154@nixpkgs.nixlore.dev>
In-Reply-To: <133928@nixpkgs.nixlore.dev>
References: <133928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133928#issuecomment-898890154
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133928` at b1af5179 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  13 packages built successfully:

- blueberry
- cinnamon.cinnamon-common
- cinnamon.cinnamon-screensaver
- cinnamon.cinnamon-session
- cinnamon.cjs
- cinnamon.nemo
- cinnamon.warpinator
- cinnamon.xapps
- cinnamon.xviewer
- python38Packages.xapp
- python39Packages.xapp
- xed-editor
- xplayer

--------

Result of `nixpkgs-review pr 133928` at b1af5179 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages built successfully:

- blueberry
- cinnamon.cinnamon-common
- cinnamon.cinnamon-gsettings-overrides
- cinnamon.cinnamon-screensaver
- cinnamon.cinnamon-session
- cinnamon.cjs
- cinnamon.nemo
- cinnamon.warpinator
- cinnamon.xapps
- cinnamon.xviewer
- python38Packages.xapp
- python39Packages.xapp
- xed-editor
- xplayer

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/desktops/cinnamon/xapps/default.nix:95:5:
```
   |
95 |     license = licenses.lgpl3;
   |     ^
```
