From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.gnome-calendar: 40.1 -> 40.2
Date: Sat, 05 Jun 2021 09:02:15 +0000
Message-ID: <125761.c855209255@nixpkgs.nixlore.dev>
In-Reply-To: <125761@nixpkgs.nixlore.dev>
References: <125761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125761#issuecomment-855209255
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125761` at 356c50f0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gnome.gnome-calendar

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/desktops/gnome/apps/gnome-calendar/default.nix:81:5:
```
   |
81 |     license = licenses.gpl3;
   |     ^
```
