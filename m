From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aisleriot: 3.22.9 -> 3.22.11
Date: Mon, 17 Aug 2020 12:41:35 +0000
Message-ID: <95671.rc471450985@nixpkgs.nixlore.dev>
In-Reply-To: <95671.patch.6e34cdadd3d8@nixpkgs.nixlore.dev>
References: <95671@nixpkgs.nixlore.dev> <95671.patch.6e34cdadd3d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95671#discussion_r471450985
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/games/aisleriot/default.nix b/pkgs/desktops/gnome-3/games/aisleriot/default.nix
> @@ -1,23 +1,31 @@
> [...]
> +    libxml2
> +    desktop-file-utils
>    ];
>  
> -  nativeBuildInputs = [ pkgconfig intltool itstool wrapGAppsHook libxml2 desktop-file-utils ];
> -  buildInputs = [ gtk3 librsvg guile_2_0 libcanberra-gtk3 ];
> +  buildInputs = [ gtk3 ninja qt5Full librsvg guile_2_0
> +  libcanberra-gtk3 appstream-glib pysolfc yelp-tools ];

`ninja appstream-glib yelp-tools` should likely got to `nativeBuildInputs`.
