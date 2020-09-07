From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] nixos/cinnamon: init
Date: Mon, 07 Sep 2020 22:54:33 +0000
Message-ID: <97256.rc484581027@nixpkgs.nixlore.dev>
In-Reply-To: <97256.rc484580249@nixpkgs.nixlore.dev>
References: <97256@nixpkgs.nixlore.dev> <97256.rc484580249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97256#discussion_r484581027
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/cinnamon.nix b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
> @@ -0,0 +1,226 @@
> [...]
> +      ];
> +      services.cinnamon.apps.enable = mkDefault true;
> +      services.gnome3.evolution-data-server.enable = true;
> +      services.gnome3.glib-networking.enable = true;
> +      services.gnome3.gnome-keyring.enable = true;
> +      services.gvfs.enable = true;
> +      services.udisks2.enable = true;
> +      services.upower.enable = mkDefault true; # config.powerManagement.enable;

everything in nixos seems work off `config.powerManagement.enable`
