From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] natural-pong: init at 0.1.0
Date: Mon, 28 Aug 2023 19:57:57 +0000
Message-ID: <234019.rc1307877083@nixpkgs.nixlore.dev>
In-Reply-To: <234019.rc1284828086@nixpkgs.nixlore.dev>
References: <234019@nixpkgs.nixlore.dev> <234019.rc1284828086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234019#discussion_r1307877083
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/natural-pong/default.nix b/pkgs/games/natural-pong/default.nix
> @@ -0,0 +1,41 @@
> +{ lib, udev, alsa-lib, vulkan-loader, xorg, libxkbcommon, wayland, pkg-config, makeWrapper, rustPlatform, fetchFromGitHub }:
> +let
> +  buildInputs = [
> +    udev alsa-lib vulkan-loader
> +    xorg.libX11 xorg.libXcursor xorg.libXrandr xorg.libXi

When I said "do not use xorg.", I  was talking about xorg DOT.

Instead of `xorg.libX11 xorg.libXcursor xorg.libXrandr xorg.libXi`, use `libX11 libXcursor libXrandr libXi`.
