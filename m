From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] nixos/cinnamon: init
Date: Sun, 06 Sep 2020 15:16:13 +0000
Message-ID: <97256.rc484081888@nixpkgs.nixlore.dev>
In-Reply-To: <97256.patch.04ea3a0ff68d@nixpkgs.nixlore.dev>
References: <97256@nixpkgs.nixlore.dev> <97256.patch.04ea3a0ff68d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97256#discussion_r484081888
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/cinnamon.nix b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
> @@ -0,0 +1,260 @@
> [...]
> +        cinnamon-settings-daemon
> +        gnome3.libgnomekbd
> +
> +        # theme
> +        pkgs.gnome3.adwaita-icon-theme
> +        pkgs.hicolor-icon-theme
> +        pkgs.gnome3.gnome-themes-extra
> +        pkgs.gtk3.out # for gtk-launch

some of this is duplicated from above
