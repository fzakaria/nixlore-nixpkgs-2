From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-media-player: add optional dbus dependency
Date: Fri, 15 Jul 2022 14:19:10 +0000
Message-ID: <181587.rc922212891@nixpkgs.nixlore.dev>
In-Reply-To: <181587.patch.9f80c7486b81@nixpkgs.nixlore.dev>
References: <181587@nixpkgs.nixlore.dev> <181587.patch.9f80c7486b81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181587#discussion_r922212891
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/jellyfin-media-player/default.nix b/pkgs/applications/video/jellyfin-media-player/default.nix
> @@ -23,6 +23,7 @@
>  , qtwebengine
>  , qtx11extras
>  , jellyfin-web
> +, withDbus ? true, dbus

```suggestion
, withDbus ? stdenv.isLinux, dbus
```
