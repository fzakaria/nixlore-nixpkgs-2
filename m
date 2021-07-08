From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bic: init at 1.0.0
Date: Thu, 08 Jul 2021 22:47:23 +0000
Message-ID: <129678.rc666563937@nixpkgs.nixlore.dev>
In-Reply-To: <129678.patch.26f2495d4012@nixpkgs.nixlore.dev>
References: <129678@nixpkgs.nixlore.dev> <129678.patch.26f2495d4012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129678#discussion_r666563937
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bic/default.nix b/pkgs/development/interpreters/bic/default.nix
> @@ -0,0 +1,24 @@
> +{lib, stdenv, fetchurl, readline, gmp, flex, bison}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "bic";
> +  version = "1.0.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/hexagonal-sun/${pname}/releases/download/v${version}/${pname}-v${version}.tar.gz";

Can we fetch the git repo instead?
