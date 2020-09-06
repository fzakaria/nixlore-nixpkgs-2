From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] nixos/cinnamon: init
Date: Sun, 06 Sep 2020 16:09:08 +0000
Message-ID: <97256.rc484087360@nixpkgs.nixlore.dev>
In-Reply-To: <97256.rc484081790@nixpkgs.nixlore.dev>
References: <97256@nixpkgs.nixlore.dev> <97256.rc484081790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97256#discussion_r484087360
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/cinnamon.nix b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
> @@ -0,0 +1,260 @@
> [...]
> +        gnome-menus
> +        gnome3.adwaita-icon-theme
> +        gtk3.out
> +        hicolor-icon-theme
> +        lightlocker
> +        nixos-artwork.wallpapers.simple-dark-gray
> +        onboard
> +        qgnomeplatform

I actually believe, since the module was changed, we don't need to add `qgnomeplatform` to  systemPackages because it does this for you.
