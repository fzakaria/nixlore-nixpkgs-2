From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: optional Wayland support
Date: Sun, 23 Jan 2022 03:12:38 +0000
Message-ID: <156117.rc790208533@nixpkgs.nixlore.dev>
In-Reply-To: <156117.patch.fa74c63bdc10@nixpkgs.nixlore.dev>
References: <156117@nixpkgs.nixlore.dev> <156117.patch.fa74c63bdc10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156117#discussion_r790208533
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/vlc/default.nix b/pkgs/applications/video/vlc/default.nix
> @@ -62,16 +62,15 @@
> [...]
>  , zlib
>  
>  , chromecastSupport ? true, libmicrodns, protobuf
>  , jackSupport ? false
>  , onlyLibVLC ? false
>  , skins2Support ? !onlyLibVLC, freetype
> -, withQt5 ? true, qtbase, qtsvg, qtx11extras, wrapQtAppsHook
> +, waylandSupport ? false, wayland, wayland-protocols

```suggestion
, waylandSupport ? true, wayland, wayland-protocols
```
