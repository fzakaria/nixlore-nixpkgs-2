From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aisleriot: 3.22.9 -> 3.22.11
Date: Mon, 17 Aug 2020 12:45:08 +0000
Message-ID: <95671.rc471452862@nixpkgs.nixlore.dev>
In-Reply-To: <95671.patch.6e34cdadd3d8@nixpkgs.nixlore.dev>
References: <95671@nixpkgs.nixlore.dev> <95671.patch.6e34cdadd3d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95671#discussion_r471452862
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/games/aisleriot/default.nix b/pkgs/desktops/gnome-3/games/aisleriot/default.nix
> @@ -1,23 +1,31 @@
> [...]
> +    itstool
> +    libxml2
> +    desktop-file-utils
>    ];
>  
> -  nativeBuildInputs = [ pkgconfig intltool itstool wrapGAppsHook libxml2 desktop-file-utils ];
> -  buildInputs = [ gtk3 librsvg guile_2_0 libcanberra-gtk3 ];
> +  buildInputs = [ gtk3 ninja qt5Full librsvg guile_2_0

guile_3_0 is apparently supported:

https://gitlab.gnome.org/GNOME/aisleriot/-/commit/4c79d5b039cc24066ed12d6b04b43954d29e9434
