From: "babbaj" <babbaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-artwork: fix gnome not adding nixos wallpapers to list of backgrounds
Date: Thu, 21 Apr 2022 14:37:17 +0000
Message-ID: <169521.rc855259852@nixpkgs.nixlore.dev>
In-Reply-To: <169521.rc855208970@nixpkgs.nixlore.dev>
References: <169521@nixpkgs.nixlore.dev> <169521.rc855208970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169521#discussion_r855259852
X-GitHub-Login: babbaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
> @@ -439,6 +439,7 @@ in
>          gnome-shell-extensions
>          gnome-themes-extra
>          pkgs.gnome-tour # GNOME Shell detects the .desktop file on first log-in.
> +        pkgs.nixos-artwork.wallpapers.simple-blue
>          pkgs.nixos-artwork.wallpapers.simple-dark-gray
>          pkgs.nixos-artwork.wallpapers.simple-dark-gray-bottom

that would work but having both at the same time defeats the point of the feature and also doesn't allow you to choose the blue wallpaper with dark theme
