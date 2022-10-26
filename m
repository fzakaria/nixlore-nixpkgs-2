From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencpn: add darwin support
Date: Wed, 26 Oct 2022 17:11:45 +0000
Message-ID: <197759.rc1005962956@nixpkgs.nixlore.dev>
In-Reply-To: <197759.rc1005518860@nixpkgs.nixlore.dev>
References: <197759@nixpkgs.nixlore.dev> <197759.rc1005518860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197759#discussion_r1005962956
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/opencpn/default.nix b/pkgs/applications/misc/opencpn/default.nix
> @@ -48,9 +51,32 @@ stdenv.mkDerivation rec {
>      hash = "sha256-sNZYf/2gtjRrrGPuazVnKTgcuIQpKPazhexqlK21T4g=";
>    };
>  
> -  nativeBuildInputs = [ cmake lsb-release pkg-config ];
> +  patches = [
> +    (fetchpatch {
> +      url = "https://patch-diff.githubusercontent.com/raw/OpenCPN/OpenCPN/pull/2473.patch";

Done.
