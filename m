From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove Python2 dependencies from nixos/gnome
Date: Sun, 27 Mar 2022 09:03:13 +0000
Message-ID: <165868.rc835875515@nixpkgs.nixlore.dev>
In-Reply-To: <165868.patch.a3954182ba44@nixpkgs.nixlore.dev>
References: <165868@nixpkgs.nixlore.dev> <165868.patch.a3954182ba44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165868#discussion_r835875515
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
> @@ -279,6 +279,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - `services.gnome.experimental-features.realtime-scheduling` option has been removed, as GNOME Shell now [uses rtkit](https://gitlab.gnome.org/GNOME/mutter/-/merge_requests/2060). Use `security.rtkit.enable = true;` instead. As before, you will need to have it enabled using GSettings.
>  
> +- `services.telepathy.enable` has been changed from default `true` to default `false` under `services.x11.desktop-managers.gnome`, one should enable it in their configs if using Empathy or Polaris.

`services.x11.desktop-managers.gnome` is not a thing. I would recommend talking about GNOME module. Also Polaris → Polari.
