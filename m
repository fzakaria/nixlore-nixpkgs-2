From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] StarUML: 2.8.1 -> 4.0.1
Date: Tue, 24 Aug 2021 21:54:08 +0000
Message-ID: <135599.rc695243541@nixpkgs.nixlore.dev>
In-Reply-To: <135599.patch.e7ba48d87d03@nixpkgs.nixlore.dev>
References: <135599@nixpkgs.nixlore.dev> <135599.patch.e7ba48d87d03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135599#discussion_r695243541
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/staruml/default.nix b/pkgs/tools/misc/staruml/default.nix
> @@ -1,23 +1,32 @@
> [...]
> +, gdk-pixbuf, pango, cairo
> +, expat, libdrm, mesa
> +, alsa-lib, at-spi2-core, cups }:
>  
>  let
>    LD_LIBRARY_PATH = lib.makeLibraryPath
> -    [ glib gtk2 gdk-pixbuf alsa-lib nss nspr GConf cups libgcrypt dbus libXdamage expat ];
> +  [ glib gtk3 xorg.libXdamage

```suggestion
  glib gtk3 xorg.libXdamage
```
