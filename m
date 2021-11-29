From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwjs: 0.33.4 -> 0.54.1
Date: Mon, 29 Nov 2021 19:10:19 +0000
Message-ID: <147921.rc758658860@nixpkgs.nixlore.dev>
In-Reply-To: <147921.patch.11313ae4112f@nixpkgs.nixlore.dev>
References: <147921@nixpkgs.nixlore.dev> <147921.patch.11313ae4112f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147921#discussion_r758658860
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/nwjs/default.nix b/pkgs/development/tools/nwjs/default.nix
> @@ -15,12 +16,13 @@ let
>    nwEnv = buildEnv {
>      name = "nwjs-env";
>      paths = [
> -      xorg.libX11 xorg.libXrender glib /*gtk2*/ gtk3 atk pango cairo gdk-pixbuf
> +      xorg.libX11 xorg.libXrender glib /*gtk2*/ gtk3 atk at-spi2-core pango cairo gdk-pixbuf

```suggestion
      xorg.libX11 xorg.libXrender glib gtk3 atk at-spi2-core pango cairo gdk-pixbuf
```
