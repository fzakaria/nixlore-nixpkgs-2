From: "mschuwalow" <mschuwalow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bottles: update version + bugfixes
Date: Mon, 16 Aug 2021 20:28:24 +0000
Message-ID: <134289.rc689837086@nixpkgs.nixlore.dev>
In-Reply-To: <134289.patch.cb41c9c23e15@nixpkgs.nixlore.dev>
References: <134289@nixpkgs.nixlore.dev> <134289.patch.cb41c9c23e15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134289#discussion_r689837086
X-GitHub-Login: mschuwalow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bottles/default.nix b/pkgs/applications/misc/bottles/default.nix
> @@ -3,18 +3,18 @@
>  , desktop-file-utils, gsettings-desktop-schemas, libnotify, libhandy
>  , python3Packages, gettext
>  , appstream-glib, gdk-pixbuf, glib, gobject-introspection, gspell, gtk3
> -, steam-run-native
> +, steam-run-native, xdg-utils, pciutils

```suggestion
, steam-run, xdg-utils, pciutils, cabextract, wineWowPackages
```
