From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squashfs-tools-ng: 1.0.4 -> 1.1.0
Date: Thu, 01 Apr 2021 21:36:12 +0000
Message-ID: <118284.rc605959660@nixpkgs.nixlore.dev>
In-Reply-To: <118284.patch.725e4a0f6fcf@nixpkgs.nixlore.dev>
References: <118284@nixpkgs.nixlore.dev> <118284.patch.725e4a0f6fcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118284#discussion_r605959660
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/squashfs-tools-ng/default.nix b/pkgs/tools/filesystems/squashfs-tools-ng/default.nix
> @@ -1,17 +1,17 @@
> -{ stdenv, lib, fetchurl, doxygen, graphviz, perl, pkg-config
> +{ stdenv, lib, fetchurl, doxygen, graphviz, perl, pkgconfig

Please revert that change as it fails ofborg no aliases check.
