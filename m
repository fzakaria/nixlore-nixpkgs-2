From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] nixos/cinnamon: init
Date: Sun, 06 Sep 2020 15:18:29 +0000
Message-ID: <97256.rc484082128@nixpkgs.nixlore.dev>
In-Reply-To: <97256.rc484081583@nixpkgs.nixlore.dev>
References: <97256@nixpkgs.nixlore.dev> <97256.rc484081583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97256#discussion_r484082128
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/cinnamon.nix b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
> @@ -0,0 +1,260 @@
> [...]
> +        xapps
> +      ];
> +      services.cinnamon.apps.enable = mkDefault true;
> +      services.gnome3.evolution-data-server.enable = true;
> +      services.gnome3.glib-networking.enable = true;
> +      services.gnome3.gnome-keyring.enable = true;
> +      services.gvfs.enable = true;
> +      services.gnome3.rygel.enable = mkDefault true;

` A home media solution (UPnP AV MediaServer) that allows you to easily share audio, video and pictures to other devices`. I believe that's used in a sharing feature in gnome-control-center. You should probably check if/how sharing works for the cinnamon one.
