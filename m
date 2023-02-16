From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: add libplacebo
Date: Thu, 16 Feb 2023 19:58:36 +0000
Message-ID: <197979.rc1108963919@nixpkgs.nixlore.dev>
In-Reply-To: <197979@nixpkgs.nixlore.dev>
References: <197979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197979#discussion_r1108963919
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg-full/default.nix b/pkgs/development/libraries/ffmpeg-full/default.nix
> @@ -442,9 +445,9 @@ stdenv.mkDerivation rec {
>    buildInputs = [
>      bzip2 celt dav1d fontconfig freetype frei0r fribidi game-music-emu gnutls gsm
>      libjack2 ladspaH lame libaom libass libbluray libbs2b libcaca libdc1394 libmodplug libmysofa
> -    libogg libopenmpt libopus librsvg libssh libtheora libvdpau libvorbis libvpx libwebp libX11
> +    libogg libopenmpt libopus libplacebo librsvg libssh libtheora libvdpau libvorbis libvpx libwebp libX11

Those should be optional, too and not silently be null.
