From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] mate: update packages
Date: Fri, 02 Apr 2021 23:51:58 +0000
Message-ID: <118367.rc606511076@nixpkgs.nixlore.dev>
In-Reply-To: <118367.patch.7501beac87f5@nixpkgs.nixlore.dev>
References: <118367@nixpkgs.nixlore.dev> <118367.patch.7501beac87f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118367#discussion_r606511076
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/mate/mate-control-center/default.nix b/pkgs/desktops/mate/mate-control-center/default.nix
> @@ -1,15 +1,16 @@
>  { lib, stdenv, fetchurl, pkg-config, gettext, itstool, libxml2, dbus-glib,
>    libxklavier, libcanberra-gtk3, librsvg, libappindicator-gtk3,
> -  desktop-file-utils, dconf, gtk3, polkit, mate, hicolor-icon-theme, wrapGAppsHook
> +  desktop-file-utils, dconf, gtk3, polkit, mate, hicolor-icon-theme, wrapGAppsHook,
> +  mateUpdateScript

```suggestion
, desktop-file-utils, dconf, gtk3, polkit, mate, hicolor-icon-theme, wrapGAppsHook
, mateUpdateScript
```
