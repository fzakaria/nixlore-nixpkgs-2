From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] westonLite: disable JPEG and LCMS2 support
Date: Wed, 31 May 2023 17:30:56 +0000
Message-ID: <234436.rc1212063461@nixpkgs.nixlore.dev>
In-Reply-To: <234436.patch.463a4c7aa094@nixpkgs.nixlore.dev>
References: <234436@nixpkgs.nixlore.dev> <234436.patch.463a4c7aa094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234436#discussion_r1212063461
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/weston/default.nix b/pkgs/applications/window-managers/weston/default.nix
> @@ -1,10 +1,12 @@
>  { lib, stdenv, fetchurl
>  , meson, ninja, pkg-config, python3, wayland-scanner
> -, cairo, dbus, lcms2, libdrm, libevdev, libinput, libjpeg, libxkbcommon, mesa
> -, seatd, wayland, wayland-protocols, xcbutilcursor
> +, cairo, dbus, libdrm, libevdev, libinput, libxkbcommon, mesa, seatd, wayland
> +, wayland-protocols, xcbutilcursor

For the future: Why not keep `, seatd, wayland` on the second line to keep the diff cleaner. I'd be fine with lines getting shorter as a rewrapping of multiple lines to 80 characters makes diffs so unreadable.

PS: I'm really starting to understand why we're switching to the one dependency per line style.
