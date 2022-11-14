From: "48cf" <48cf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] limine: init at 4.20230120.0
Date: Mon, 14 Nov 2022 10:59:20 +0000
Message-ID: <194841.rc1021356287@nixpkgs.nixlore.dev>
In-Reply-To: <194841.rc1021318344@nixpkgs.nixlore.dev>
References: <194841@nixpkgs.nixlore.dev> <194841.rc1021318344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194841#discussion_r1021356287
X-GitHub-Login: 48cf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/bootloaders/limine/default.nix b/pkgs/tools/bootloaders/limine/default.nix
> @@ -0,0 +1,31 @@
> +{ pkgs, lib, fetchurl, llvm } :
> +
> +pkgs.stdenv.mkDerivation rec {
> +  name = "limine";
> +  version = "4.20221006.1";
> +  src = fetchurl {

I used `fetchurl` here because I need the release tarball instead of the repository itself. The tarballs have all the dependencies needed for building the package.
