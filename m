From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 0ad A24b building now
Date: Thu, 25 Feb 2021 18:50:40 +0000
Message-ID: <114386.rc583082593@nixpkgs.nixlore.dev>
In-Reply-To: <114386.patch.d1dad9125341@nixpkgs.nixlore.dev>
References: <114386@nixpkgs.nixlore.dev> <114386.patch.d1dad9125341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114386#discussion_r583082593
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/0ad/game.nix b/pkgs/games/0ad/game.nix
> @@ -1,30 +1,115 @@
> -{ stdenv, lib, perl, fetchurl, python2
> -, pkg-config, spidermonkey_38, boost, icu, libxml2, libpng, libsodium
> -, libjpeg, zlib, curl, libogg, libvorbis, enet, miniupnpc
> -, openal, libGLU, libGL, xorgproto, libX11, libXcursor, nspr, SDL2
> -, gloox, nvidia-texture-tools
> -, withEditor ? true, wxGTK ? null
> +{stdenv
> +,cargo

Commonly we add a space after the comma whenever we use this style for dependencies.

e.g.:

```
{ stdenv
, cargo
, lib
, ...
}
```
