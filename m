From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bootcommander: init at 1.17.00, libopenblt: init at 1.17.00
Date: Tue, 12 Sep 2023 15:35:30 +0000
Message-ID: <243137.rc1323229788@nixpkgs.nixlore.dev>
In-Reply-To: <243137.rc1271607655@nixpkgs.nixlore.dev>
References: <243137@nixpkgs.nixlore.dev> <243137.rc1271607655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243137#discussion_r1323229788
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/bootcommander/default.nix b/pkgs/development/embedded/bootcommander/default.nix
> @@ -0,0 +1,32 @@
> +{ lib, stdenv, fetchgit, cmake, libopenblt }:
> +
> +stdenv.mkDerivation rec {
> +
> +  pname = "bootcommander";
> +  version = "011500";

Seems like official versions use dots: https://sourceforge.net/projects/openblt/files/OpenBLT%20stable/
