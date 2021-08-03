From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shutter: 0.94.3 -> 0.97
Date: Tue, 03 Aug 2021 20:49:40 +0000
Message-ID: <132565.rc682092266@nixpkgs.nixlore.dev>
In-Reply-To: <132565.patch.ac72256745ee@nixpkgs.nixlore.dev>
References: <132565@nixpkgs.nixlore.dev> <132565.patch.ac72256745ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132565#discussion_r682092266
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/shutter/default.nix b/pkgs/applications/graphics/shutter/default.nix
> @@ -1,39 +1,104 @@
> [...]
> -      ImageMagick WWWMechanize HTTPDate HTMLForm HTMLParser HTMLTagset JSONMaybeXS
> -      commonsense HTTPCookies NetOAuth PathClass GooCanvas X11Protocol Cairo
> -      EncodeLocale TryTiny TypesSerialiser LWPMediaTypes
> +    [
> +      # Not sure if these are needed
> +      # Gnome2 Gnome2Canvas Gnome2VFS Gtk2AppIndicator Gtk2Unique
> +      ImageMagick
> +      Cairo

```suggestion
    # Not sure if these are needed
    # Gnome2 Gnome2Canvas Gnome2VFS Gtk2AppIndicator Gtk2Unique
    ImageMagick
    Cairo
```
