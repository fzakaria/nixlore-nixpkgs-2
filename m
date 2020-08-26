From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] viewnior: 1.6 -> 1.7 & change upstream
Date: Wed, 26 Aug 2020 16:44:35 +0000
Message-ID: <96319.rc477441606@nixpkgs.nixlore.dev>
In-Reply-To: <96319.patch.c565facd9d68@nixpkgs.nixlore.dev>
References: <96319@nixpkgs.nixlore.dev> <96319.patch.c565facd9d68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96319#discussion_r477441606
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/viewnior/default.nix b/pkgs/applications/graphics/viewnior/default.nix
> @@ -1,18 +1,24 @@
> [...]
> +    ninja
> +    pkgconfig
> +    desktop-file-utils
> +  ];
> +
>    buildInputs =
>      [ pkgconfig gtk2 libpng exiv2 lcms intltool gettext
>        shared-mime-info glib gdk-pixbuf perl

i believe pkgsconfig, intltool, and gettext usually go in naviteBuildInputs
```suggestion
  buildInputs =
    [ gtk2 libpng exiv2 lcms
      shared-mime-info glib gdk-pixbuf perl
```
