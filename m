From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Initial implementation of cross-compilation to Knuth's MMIX
Date: Wed, 04 Nov 2020 15:52:50 +0000
Message-ID: <102766.rc517445439@nixpkgs.nixlore.dev>
In-Reply-To: <102766.patch.445dde63041d@nixpkgs.nixlore.dev>
References: <102766@nixpkgs.nixlore.dev> <102766.patch.445dde63041d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102766#discussion_r517445439
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mmixware/default.nix b/pkgs/development/tools/mmixware/default.nix
> @@ -0,0 +1,42 @@
> +{ stdenv, fetchurl, tetex }:
> +
> +stdenv.mkDerivation {
> +  name = "mmixware";
> +
> +  src = fetchurl {
> +    url = "https://www-cs-faculty.stanford.edu/~knuth/programs/mmix.tar.gz";

Are there versioned downloads?
