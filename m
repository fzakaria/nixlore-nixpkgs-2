From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Budgie Desktop
Date: Fri, 17 Feb 2023 13:31:31 +0000
Message-ID: <216737.rc1109814079@nixpkgs.nixlore.dev>
In-Reply-To: <216737.patch.50198ac1f8d6@nixpkgs.nixlore.dev>
References: <216737@nixpkgs.nixlore.dev> <216737.patch.50198ac1f8d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216737#discussion_r1109814079
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/budgie.nix b/nixos/modules/services/x11/desktop-managers/budgie.nix
> @@ -0,0 +1,137 @@
> [...]
> +        # Required by Budgie Menu.
> +        gnome-menus
> +
> +        # Update user directories.
> +        xdg-user-dirs
> +      ]
> +      ++ (utils.removePackagesByName [
> +          mate.caja

Replace with Nemo (https://github.com/NixOS/nixpkgs/pull/216737#issuecomment-1434654650).
