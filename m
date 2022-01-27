From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-2048: init at 3.38.2
Date: Thu, 27 Jan 2022 10:17:39 +0000
Message-ID: <156978.rc793456641@nixpkgs.nixlore.dev>
In-Reply-To: <156978.patch.617d557d3bdd@nixpkgs.nixlore.dev>
References: <156978@nixpkgs.nixlore.dev> <156978.patch.617d557d3bdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156978#discussion_r793456641
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
> @@ -569,6 +569,7 @@ in
>          atomix
>          five-or-more
>          four-in-a-row
> +        gnome-2048

There does not appear to be an official gnome-games set, all games are just in world so it is fine here:

https://gitlab.gnome.org/GNOME/gnome-build-meta/-/blob/9eba7b5cd26e22df15b254ca41ee3219b1059c56/elements/world.bst#L21
