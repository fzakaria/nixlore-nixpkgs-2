From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fixes for cross-compilation
Date: Mon, 15 Aug 2022 12:57:12 +0000
Message-ID: <186564.rc945697442@nixpkgs.nixlore.dev>
In-Reply-To: <186564.patch.c6568adb0051@nixpkgs.nixlore.dev>
References: <186564@nixpkgs.nixlore.dev> <186564.patch.c6568adb0051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186564#discussion_r945697442
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/notify-osd-customizable/default.nix b/pkgs/applications/misc/notify-osd-customizable/default.nix
> @@ -24,9 +24,9 @@ in stdenv.mkDerivation rec {
> [...]
>  
> -  nativeBuildInputs = [ pkg-config ];
> +  nativeBuildInputs = [ pkg-config makeWrapper ];
>    buildInputs = [
> -    glib libwnck libnotify dbus-glib makeWrapper
> +    glib libwnck libnotify dbus-glib
>      gsettings-desktop-schemas gnome.gnome-common
>      libtool

```suggestion
```
