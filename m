From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sway: 1.5 -> 1.6; wlroots: 1.12 -> 1.13
Date: Wed, 17 Mar 2021 11:51:41 +0000
Message-ID: <116544.rc595945338@nixpkgs.nixlore.dev>
In-Reply-To: <116544.rc595540926@nixpkgs.nixlore.dev>
References: <116544@nixpkgs.nixlore.dev> <116544.rc595540926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116544#discussion_r595945338
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wlroots/default.nix b/pkgs/development/libraries/wlroots/default.nix
> @@ -23,9 +23,13 @@ stdenv.mkDerivation rec {
>    buildInputs = [
>      libGL wayland wayland-protocols libinput libxkbcommon pixman
>      xcbutilwm libX11 libcap xcbutilimage xcbutilerrors mesa
> -    libpng ffmpeg
> +    libpng ffmpeg libuuid xorg.xcbutilrenderutil xwayland

@AndersonTorres do we have a convention for that? I was a bit surprised about this but then again it shouldn't really matter anyway.
