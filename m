From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrangler: build against system OpenSSL
Date: Fri, 05 Mar 2021 07:04:48 +0000
Message-ID: <115057.rc588074572@nixpkgs.nixlore.dev>
In-Reply-To: <115057.rc587760625@nixpkgs.nixlore.dev>
References: <115057@nixpkgs.nixlore.dev> <115057.rc587760625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115057#discussion_r588074572
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/wrangler/default.nix b/pkgs/development/tools/wrangler/default.nix
> @@ -13,16 +13,18 @@ rustPlatform.buildRustPackage rec {
>  
>    cargoSha256 = "0w845virvw7mvibc76ar2hbffhfzj2v8v1xkrsssrgzyaryb48jk";
>  
> -  nativeBuildInputs = [ perl ] ++ lib.optionals stdenv.isLinux [ pkg-config ];
> +  nativeBuildInputs = [ pkg-config ];
>  
> -  buildInputs = lib.optionals stdenv.isLinux [ openssl ]
> +  buildInputs = [ openssl ]

I used to have a Mac, but recently replaced my last MacBook by a ThinkPad.

Thanks for checking!
