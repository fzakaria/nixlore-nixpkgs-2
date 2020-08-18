From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aisleriot: 3.22.9 -> 3.22.11
Date: Tue, 18 Aug 2020 03:36:42 +0000
Message-ID: <95671.rc471894347@nixpkgs.nixlore.dev>
In-Reply-To: <95671.rc471452862@nixpkgs.nixlore.dev>
References: <95671@nixpkgs.nixlore.dev> <95671.rc471452862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95671#discussion_r471894347
X-GitHub-Login: dasj19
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

And `guile` resolves to version 2.2 ... version 3 is not packaged for nixos
