From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.hitori: 3.38.1 -> 3.38.2
Date: Wed, 26 May 2021 19:55:56 +0000
Message-ID: <124532.c849075587@nixpkgs.nixlore.dev>
In-Reply-To: <124532@nixpkgs.nixlore.dev>
References: <124532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124532#issuecomment-849075587
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124532` at c9624410 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gnome.hitori

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/gnome/games/hitori/default.nix:63:5:
```
   |
63 |     license = licenses.gpl2;
   |     ^
```
