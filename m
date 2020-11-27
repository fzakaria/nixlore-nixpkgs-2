From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luxcorerender: 2.0 -> 2.4
Date: Fri, 27 Nov 2020 01:23:16 +0000
Message-ID: <101413.rc531301956@nixpkgs.nixlore.dev>
In-Reply-To: <101413.patch.3c868e390e88@nixpkgs.nixlore.dev>
References: <101413@nixpkgs.nixlore.dev> <101413.patch.3c868e390e88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101413#discussion_r531301956
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/luxcorerender/default.nix b/pkgs/tools/graphics/luxcorerender/default.nix
> @@ -1,63 +1,61 @@
> [...]
> -     # needed for GSETTINGS_SCHEMAS_PATH
> -     gsettings-desktop-schemas glib gtk3
> -     # needed for XDG_ICON_DIRS
> -     gnome3.adwaita-icon-theme
> -     makeWrapper
> -     (stdenv.lib.getLib dconf)
> -   ] ++ stdenv.lib.optionals withOpenCL [opencl-headers ocl-icd opencl-clhpp];
> +  nativeBuildInputs = [ pkgconfig cmake doxygen wrapGAppsHook ];

```suggestion
  nativeBuildInputs = [ pkg-config cmake doxygen wrapGAppsHook ];
```
