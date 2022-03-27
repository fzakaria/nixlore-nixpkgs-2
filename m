From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove Python2 dependencies from nixos/gnome
Date: Sun, 27 Mar 2022 09:01:28 +0000
Message-ID: <165868.rc835875289@nixpkgs.nixlore.dev>
In-Reply-To: <165868.patch.a3954182ba44@nixpkgs.nixlore.dev>
References: <165868@nixpkgs.nixlore.dev> <165868.patch.a3954182ba44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165868#discussion_r835875289
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
> @@ -386,7 +386,7 @@ in
>        services.gnome.rygel.enable = mkDefault true;
>        services.gvfs.enable = true;
>        services.system-config-printer.enable = (mkIf config.services.printing.enable (mkDefault true));
> -      services.telepathy.enable = mkDefault true;
> +      services.telepathy.enable = mkDefault false;

You can just remove the line altogether.
