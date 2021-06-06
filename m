From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] gnome.gnome-calendar: 40.1 -> 40.2
Date: Sun, 06 Jun 2021 09:58:30 +0000
Message-ID: <125927.c855372037@nixpkgs.nixlore.dev>
In-Reply-To: <125927@nixpkgs.nixlore.dev>
References: <125927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125927#issuecomment-855372037
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125927` at e2b98785 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
--------

Result of `nixpkgs-review pr 125927` at e2b98785 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gnome.gnome-calendar
