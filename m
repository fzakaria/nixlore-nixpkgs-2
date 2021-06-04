From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnomeExtensions.night-theme-switcher: 40 -> 50
Date: Fri, 04 Jun 2021 20:24:09 +0000
Message-ID: <125725.c854979723@nixpkgs.nixlore.dev>
In-Reply-To: <125725@nixpkgs.nixlore.dev>
References: <125725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125725#issuecomment-854979723
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125725` at f355c93d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gnomeExtensions.night-theme-switcher

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/desktops/gnome/extensions/night-theme-switcher/default.nix:28:5:
```
   |
28 |     license = licenses.gpl3;
   |     ^
```
