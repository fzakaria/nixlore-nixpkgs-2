From: "simoneruffini" <simoneruffini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bootcommander: init at 1.17.00, libopenblt: init at 1.17.00
Date: Sat, 25 May 2024 22:07:13 +0000
Message-ID: <243137.rc1614906234@nixpkgs.nixlore.dev>
In-Reply-To: <243137.rc1271607655@nixpkgs.nixlore.dev>
References: <243137@nixpkgs.nixlore.dev> <243137.rc1271607655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243137#discussion_r1614906234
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

done
