From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdbusmenu: require glib-2.0 in pkg-config
Date: Sun, 02 Jul 2023 15:06:46 +0000
Message-ID: <229404.rc1249563519@nixpkgs.nixlore.dev>
In-Reply-To: <229404.patch.3fe4a8820c73@nixpkgs.nixlore.dev>
References: <229404@nixpkgs.nixlore.dev> <229404.patch.3fe4a8820c73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229404#discussion_r1249563519
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdbusmenu/requires-glib.patch b/pkgs/development/libraries/libdbusmenu/requires-glib.patch
> @@ -0,0 +1,11 @@
> [...]
> ++++ b/libdbusmenu-glib/dbusmenu-glib-0.4.pc.in
> +@@ -5,7 +5,7 @@
> + includedir=@includedir@
> +
> + Cflags: -I''${includedir}/libdbusmenu-glib-0.4
> +-Requires:
> ++Requires: glib-2.0
> + Libs: -L''${libdir} -ldbusmenu-glib

```suggestion
 Libs: -L${libdir} -ldbusmenu-glib
```
