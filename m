From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwg-panel: init at 0.3.2
Date: Thu, 17 Jun 2021 12:37:25 +0000
Message-ID: <127163.rc653523467@nixpkgs.nixlore.dev>
In-Reply-To: <127163.patch.2ccb0e4b8677@nixpkgs.nixlore.dev>
References: <127163@nixpkgs.nixlore.dev> <127163.patch.2ccb0e4b8677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127163#discussion_r653523467
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nwg-panel/default.nix b/pkgs/applications/misc/nwg-panel/default.nix
> @@ -0,0 +1,68 @@
> +{ lib, fetchFromGitHub
> +, python3Packages, wrapGAppsHook, gobject-introspection
> +, gtk-layer-shell, pango, gdk-pixbuf, atk
> +# Extra packages called by various internal nwg-panel modules
> +, sway             # swaylock, swaymsg
> +, systemd          # systemctl
> +, wlr-randr        # wlr-randr
> +, nwg-menu ? null

```suggestion
, nwg-menu
```
