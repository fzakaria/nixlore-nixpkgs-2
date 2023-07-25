From: "simoneruffini" <simoneruffini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bootcommander: init at 1.17.00, libopenblt: init at 1.17.00
Date: Tue, 25 Jul 2023 10:57:11 +0000
Message-ID: <243137.rc1273362378@nixpkgs.nixlore.dev>
In-Reply-To: <243137.rc1271607655@nixpkgs.nixlore.dev>
References: <243137@nixpkgs.nixlore.dev> <243137.rc1271607655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243137#discussion_r1273362378
X-GitHub-Login: simoneruffini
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

the relase page states no version number but a tag called `libopenblt_011500`
the problem is that this is not the actual version of the application but the version of the repo that contains both the library and the bootcommander application. Therefore I don't know how to set the correct version of the application and library and use that variable to fetch the repo since it differs to the github tag
