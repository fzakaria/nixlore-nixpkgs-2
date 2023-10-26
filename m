From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] blender: implement multiple versions, move to fetchFromGitea
Date: Thu, 26 Oct 2023 08:13:12 +0000
Message-ID: <257780.rc1372765532@nixpkgs.nixlore.dev>
In-Reply-To: <257780.patch.2f21b6da4d43@nixpkgs.nixlore.dev>
References: <257780@nixpkgs.nixlore.dev> <257780.patch.2f21b6da4d43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257780#discussion_r1372765532
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -1,243 +1,54 @@
> [...]
> -, waylandSupport ? stdenv.isLinux, pkg-config, wayland, wayland-protocols, libffi, libdecor, libxkbcommon, dbus
> -, potrace
> -, openxr-loader
> -, embree, gmp, libharu
> -, openpgl
> -, mesa
> -, runCommand
> +{ config, lib, stdenv, llvmPackages_10, darwin, callPackage, python310Packages

Please format one per line
