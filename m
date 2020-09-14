From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?GPG_Agent_Pinentry_Gnome3_window_doesn=E2=80=99t_inherit_Adwait?= =?utf-8?q?a_Dark_theme_on_NixOS_20.09?=
Date: Mon, 14 Sep 2020 22:46:24 +0000
Message-ID: <98013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98013
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On **NixOS 20.03** channel it used to work (Adwaita Dark was used instead). As far as I remember just because I set `environment.variables.GTK_THEME = "Adwaita:dark";` (see https://github.com/unclechu/nixos-config/blob/41e8bc34a12d018f645cfabcd892cab381e583c1/configuration.nix#L125).

But when I switched to `nixos-unstable` channel it stopped inheriting the dark theme. As well as now on `nixos-20.09`:
![2020-09-14-132244_6400x2864_scrot](https://user-images.githubusercontent.com/799353/93145461-09335180-f6f5-11ea-86bd-165003cb1d6b.png)

My GnuPG config:
https://github.com/unclechu/nixos-config/blob/41e8bc34a12d018f645cfabcd892cab381e583c1/configuration.nix#L157

---
GitHub: https://github.com/NixOS/nixpkgs/issues/98013
