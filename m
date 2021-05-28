From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.dash-to-panel: 40 -> 42
Date: Fri, 28 May 2021 16:11:59 +0000
Message-ID: <124767.c850524391@nixpkgs.nixlore.dev>
In-Reply-To: <124767@nixpkgs.nixlore.dev>
References: <124767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124767#issuecomment-850524391
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124767` at b6d4d14f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gnomeExtensions.dash-to-panel

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/gnome/extensions/dash-to-panel/default.nix:24:5:
```
   |
24 |     license = licenses.gpl2;
   |     ^
```
