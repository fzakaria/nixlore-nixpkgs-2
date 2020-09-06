From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] nixos/cinnamon: init
Date: Sun, 06 Sep 2020 15:13:53 +0000
Message-ID: <97256.rc484081617@nixpkgs.nixlore.dev>
In-Reply-To: <97256.patch.04ea3a0ff68d@nixpkgs.nixlore.dev>
References: <97256@nixpkgs.nixlore.dev> <97256.patch.04ea3a0ff68d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97256#discussion_r484081617
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/cinnamon.nix b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
> @@ -0,0 +1,260 @@
> [...]
> +      services.gnome3.rygel.enable = mkDefault true;
> +      services.gsignond.enable = mkDefault true;
> +      services.gsignond.plugins = with pkgs.gsignondPlugins; [ lastfm mail oauth ];
> +      services.udisks2.enable = true;
> +      services.upower.enable = mkDefault true; # config.powerManagement.enable;
> +      services.xserver.libinput.enable = mkDefault true;
> +      services.xserver.updateDbusEnvironment = true;
> +      services.zeitgeist.enable = mkDefault true;

same with pantheon, not used here
