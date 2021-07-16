From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove gdk_pixbuf alias
Date: Fri, 16 Jul 2021 18:38:40 +0000
Message-ID: <130350.rc671455664@nixpkgs.nixlore.dev>
In-Reply-To: <130350.patch.26713e22410c@nixpkgs.nixlore.dev>
References: <130350@nixpkgs.nixlore.dev> <130350.patch.26713e22410c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130350#discussion_r671455664
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
> @@ -312,7 +312,7 @@ lib.makeScope pkgs.newScope (self: with self; {
>  
>    # added 2019-02-08
>    inherit (pkgs) atk glib gobject-introspection gspell webkitgtk gtk3 gtkmm3
> -      libgtop libgudev libhttpseverywhere librsvg libsecret gdk_pixbuf gtksourceview gtksourceviewmm gtksourceview4
> +      libgtop libgudev libhttpseverywhere librsvg libsecret gdk-pixbuf gtksourceview gtksourceviewmm gtksourceview4

We can just drop it from here since `gnome.gdk_pixbuf` was just another legacy alias.
