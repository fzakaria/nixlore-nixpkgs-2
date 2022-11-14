From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neko: fix build on aarch64-darwin
Date: Mon, 14 Nov 2022 21:54:48 +0000
Message-ID: <200394.rc1022103052@nixpkgs.nixlore.dev>
In-Reply-To: <200394.patch.3f50d3374788@nixpkgs.nixlore.dev>
References: <200394@nixpkgs.nixlore.dev> <200394.patch.3f50d3374788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200394#discussion_r1022103052
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/neko/default.nix b/pkgs/development/compilers/neko/default.nix
> @@ -13,6 +13,13 @@ stdenv.mkDerivation rec {
>      sha256 = "19rc59cx7qqhcqlb0znwbnwbg04c1yq6xmvrwm1xi46k3vxa957g";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/HaxeFoundation/neko/commit/ff5da9b0e96cc0eabc44ad2c10b7a92623ba49ee.patch";

Please reference the origin of that patch. It is not on any branch on the upstream repository.
