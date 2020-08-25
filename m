From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libappindicator: 12.10.0 -> 12.10.1.201020200706.1
Date: Tue, 25 Aug 2020 20:21:54 +0000
Message-ID: <96296.rc476714234@nixpkgs.nixlore.dev>
In-Reply-To: <96296.patch.af62a956f064@nixpkgs.nixlore.dev>
References: <96296@nixpkgs.nixlore.dev> <96296.patch.af62a956f064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96296#discussion_r476714234
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libappindicator/default.nix b/pkgs/development/libraries/libappindicator/default.nix
> @@ -1,32 +1,41 @@
> [...]
> +  sourceRoot = "~indicator-applet-developers/libappindicator/trunk";
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    autoreconfHook
> +    vala
> +    gobject-introspection
> +    gnome2.gtkdoc # couldn't find a gnome3.gtkdoc related tool

This is actually an alias for toplevel `gtk-doc`. not sure if it's just the gtk 3 version that needs this?
