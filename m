From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] atkmm, cairomm, glibmm, pangomm: bump and rename
Date: Sun, 03 Oct 2021 04:21:55 +0000
Message-ID: <136893.rc720766331@nixpkgs.nixlore.dev>
In-Reply-To: <136893.patch.5396e1d27a69@nixpkgs.nixlore.dev>
References: <136893@nixpkgs.nixlore.dev> <136893.patch.5396e1d27a69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136893#discussion_r720766331
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-2/default.nix b/pkgs/desktops/gnome-2/default.nix
> @@ -71,7 +71,7 @@ lib.makeScope pkgs.newScope (self: with self; {
>  } // lib.optionalAttrs (config.allowAliases or true) {
>    inherit (pkgs)
>      # GTK Libs
> -    glib glibmm atk atkmm cairo pango pangomm gdk_pixbuf gtkmm2 libcanberra-gtk2
> +    glib glibmm_2_4 atk atkmm_1_6 cairo pango pangomm_1_4 gdk_pixbuf gtkmm2 libcanberra-gtk2

No point in legacy aliases since nobody would use `gnome2.glibmm_2_4`.
