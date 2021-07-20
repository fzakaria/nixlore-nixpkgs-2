From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emscripten: 2.0.1 -> 2.0.25
Date: Tue, 20 Jul 2021 07:54:16 +0000
Message-ID: <130706.rc672892394@nixpkgs.nixlore.dev>
In-Reply-To: <130706.patch.e444bd981505@nixpkgs.nixlore.dev>
References: <130706@nixpkgs.nixlore.dev> <130706.patch.e444bd981505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130706#discussion_r672892394
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/emscripten/default.nix b/pkgs/development/compilers/emscripten/default.nix
> @@ -26,21 +26,40 @@ stdenv.mkDerivation rec {
> [...]
> +    sha256 = "0kmfvd6h0p7a95z6j941vx7bcspfbxfja5ab0qihhzizfzn6719b";
>      rev = version;
>    };
>  
>    nativeBuildInputs = [ makeWrapper ];
>    buildInputs = [ nodejs python3 ];
>  
> +  resourceDir = "${llvmEnv}/lib/clang/13.0.0/";

Please substitute the version number.
