From: "serge-belov" <serge-belov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add KACST TrueType Arabic fonts
Date: Mon, 04 Apr 2022 00:17:19 +0000
Message-ID: <166166.rc841300292@nixpkgs.nixlore.dev>
In-Reply-To: <166166.rc840275872@nixpkgs.nixlore.dev>
References: <166166@nixpkgs.nixlore.dev> <166166.rc840275872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166166#discussion_r841300292
X-GitHub-Login: serge-belov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/kacst/default.nix b/pkgs/data/fonts/kacst/default.nix
> @@ -0,0 +1,21 @@
> +{ stdenv, fetchurl, lib }:
> +
> +stdenv.mkDerivation {
> +  name = "kacst-2.01";

Thanks, I'll fix that
