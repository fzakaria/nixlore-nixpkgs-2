From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.tali: 3.38.0 -> 3.38.3
Date: Wed, 10 Mar 2021 02:40:05 +0000
Message-ID: <115667.c794769199@nixpkgs.nixlore.dev>
In-Reply-To: <115667@nixpkgs.nixlore.dev>
References: <115667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115667#issuecomment-794769199
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115667` at 144ca915 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- gnome3.tali <https://gist.github.com/f986a6911a0ba86407f36f6d61ee77bc>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/gnome-3/games/tali/default.nix:35:5:
```
   |
35 |     license = licenses.gpl2;
   |     ^
```
