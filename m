From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] pkgs/tools/compression: cleanup of various packages
Date: Wed, 25 Nov 2020 20:11:57 +0000
Message-ID: <104849.rc530619445@nixpkgs.nixlore.dev>
In-Reply-To: <104849.patch.3fb92ca70b47@nixpkgs.nixlore.dev>
References: <104849@nixpkgs.nixlore.dev> <104849.patch.3fb92ca70b47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104849#discussion_r530619445
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/pigz/default.nix b/pkgs/tools/compression/pigz/default.nix
> @@ -1,31 +1,27 @@
> -{ stdenv, fetchurl, zlib, util-linux }:
> +{ stdenv, fetchurl, zlib, utillinux }:

https://github.com/NixOS/nixpkgs/pull/104776
