From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce Arcan
Date: Sun, 30 May 2021 17:56:00 +0000
Message-ID: <123287.rc642108537@nixpkgs.nixlore.dev>
In-Reply-To: <123287.patch.5173689a886d@nixpkgs.nixlore.dev>
References: <123287@nixpkgs.nixlore.dev> <123287.patch.5173689a886d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123287#discussion_r642108537
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arcan/default.nix b/pkgs/development/libraries/arcan/default.nix
> @@ -0,0 +1,136 @@
> +{ stdenv, lib, fetchFromGitHub, cmake, pkg-config, xz, libuvc, libffi, libX11
> +, libxcb, libXcomposite, libXfixes, xcbutil, xcbutilwm, libXau, libXdmcp, openal
> +, freetype, sqlite, libGL, libdrm, libxkbcommon, mesa, valgrind, luajit, libusb1
> +, harfbuzzFull, SDL2

As I have suggested before, it is a good idea to put a parameter per line.
The same applies to lists like `buildInputs`.
