From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] bespokesynth: 1.0 -> 1.1.0. Fixing issues with file loading
Date: Fri, 05 Nov 2021 10:06:13 +0000
Message-ID: <144708.rc743530626@nixpkgs.nixlore.dev>
In-Reply-To: <144708.patch.4ceb6608439a@nixpkgs.nixlore.dev>
References: <144708@nixpkgs.nixlore.dev> <144708.patch.4ceb6608439a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144708#discussion_r743530626
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bespokesynth/default.nix b/pkgs/applications/audio/bespokesynth/default.nix
> @@ -1,40 +1,19 @@
> [...]
> +  freetype, libX11, libXrandr, libXinerama, libXext, libXcursor, libGL, libusb1,
> +  libxcb, xcbutil, libxkbcommon, xcbutilkeysyms, xcb-util-cursor,
> +  gtk3, webkitgtk,
> +  python3,
> +  curl, pcre, mount, gnome, patchelf, makeWrapper,
>    # "Debug", or "Release"
> -, buildType ? "Release"
> +  buildType ? "Release",

Leading commas is the style preference for Nixpkgs, `nixpkgs-fmt` will also enforce this. Please try running `nixpkgs-fmt` on this file.
