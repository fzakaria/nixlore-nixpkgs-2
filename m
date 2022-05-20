From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Plasma 5.25
Date: Fri, 20 May 2022 20:52:02 +0000
Message-ID: <173794.rc878538512@nixpkgs.nixlore.dev>
In-Reply-To: <173794.patch.57f8d7fa0ee6@nixpkgs.nixlore.dev>
References: <173794@nixpkgs.nixlore.dev> <173794.patch.57f8d7fa0ee6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173794#discussion_r878538512
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/kwin/default.nix b/pkgs/desktops/plasma-5/kwin/default.nix
> @@ -2,17 +2,19 @@
>    mkDerivation, lib,
>    extra-cmake-modules, kdoctools, fetchpatch,
>  
> -  libepoxy, lcms2, libICE, libSM, libcap, libdrm, libinput, libxkbcommon, mesa,
> -  pipewire, udev, wayland, xcb-util-cursor, xwayland,
> +  libepoxy, lcms2, libICE, libSM, libcap, libdrm, libinput, libxkbcommon,
> +  libxcvt, mesa, pipewire, plasma-wayland-protocols, udev, wayland,
> +  wayland-protocols, xcb-util-cursor, xwayland,

Please don't reflow this. It makes the diff unredable.
