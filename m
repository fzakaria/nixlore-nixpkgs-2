From: "mawis" <mawis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kamailio: init at 5.7.1
Date: Sat, 01 Jul 2023 21:44:10 +0000
Message-ID: <240944.rc1248985786@nixpkgs.nixlore.dev>
In-Reply-To: <240944.rc1248976561@nixpkgs.nixlore.dev>
References: <240944@nixpkgs.nixlore.dev> <240944.rc1248976561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240944#discussion_r1248985786
X-GitHub-Login: mawis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sip/kamailio/default.nix b/pkgs/servers/sip/kamailio/default.nix
> @@ -0,0 +1,76 @@
> +{ callPackage
> +, fetchurl
> +, lib
> +, pkgs
> +, stdenv
> +}:
> +
> +stdenv.mkDerivation rec {

Thanks, I replaced `rec` with the `finalAttrs` pattern.
