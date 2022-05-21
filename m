From: "hamburger1984" <hamburger1984@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Plasma 5.25
Date: Sat, 21 May 2022 05:52:40 +0000
Message-ID: <173794.rc878650312@nixpkgs.nixlore.dev>
In-Reply-To: <173794.rc878538568@nixpkgs.nixlore.dev>
References: <173794@nixpkgs.nixlore.dev> <173794.rc878538568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173794#discussion_r878650312
X-GitHub-Login: hamburger1984
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/kwin/default.nix b/pkgs/desktops/plasma-5/kwin/default.nix
> @@ -21,20 +23,27 @@ mkDerivation {
>    pname = "kwin";
>    nativeBuildInputs = [ extra-cmake-modules kdoctools ];
>    buildInputs = [
> -    libepoxy lcms2 libICE libSM libcap libdrm libinput libxkbcommon mesa pipewire
> -    udev wayland xcb-util-cursor xwayland
> +    libepoxy lcms2 libICE libSM libcap libdrm libinput libxkbcommon libxcvt
> +    mesa pipewire plasma-wayland-protocols udev wayland wayland-protocols
> +    xcb-util-cursor xwayland

moving all additions to a separate line + keep current formatting
