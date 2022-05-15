From: "dwarfmaster" <dwarfmaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arcan.arcan: 0.6.1 -> 0.6.1.1
Date: Sun, 15 May 2022 00:16:55 +0000
Message-ID: <173056.rc873088468@nixpkgs.nixlore.dev>
In-Reply-To: <173056.rc873072468@nixpkgs.nixlore.dev>
References: <173056@nixpkgs.nixlore.dev> <173056.rc873072468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173056#discussion_r873088468
X-GitHub-Login: dwarfmaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/arcan/arcan/default.nix b/pkgs/desktops/arcan/arcan/default.nix
> @@ -106,7 +106,6 @@ stdenv.mkDerivation rec {
>      ./000-openal.patch
>      ./001-luajit.patch
>      ./002-libuvc.patch
> -    ./003-freetype.patch

It was failing to apply, and it's building without. It seems `arcan` changed the handling of freetype to a `find_package` based workflow that works out of the box.
