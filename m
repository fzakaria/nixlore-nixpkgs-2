From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] nixos/cinnamon: init
Date: Sat, 05 Sep 2020 19:43:28 +0000
Message-ID: <97256.rc483981660@nixpkgs.nixlore.dev>
In-Reply-To: <97256.patch.04ea3a0ff68d@nixpkgs.nixlore.dev>
References: <97256@nixpkgs.nixlore.dev> <97256.patch.04ea3a0ff68d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97256#discussion_r483981660
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/cinnamon.nix b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
> @@ -0,0 +1,155 @@
> [...]
> +
> +      # utils needed by some scripts
> +      pkgs.killall
> +
> +      # session requirements
> +      cinnamon-screensaver
> +      # nemo-autostart: provided by nemo
> +      pkgs.gnome3.networkmanagerapplet

is it that we need the service running `programs.nm-applet.enable`. We're preferring to use this over the xdg-autostart in the package.
