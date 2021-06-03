From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Aarch64 darwin eval
Date: Thu, 03 Jun 2021 07:45:18 +0000
Message-ID: <125184.rc644563913@nixpkgs.nixlore.dev>
In-Reply-To: <125184.patch.9e6417f2a4e0@nixpkgs.nixlore.dev>
References: <125184@nixpkgs.nixlore.dev> <125184.patch.9e6417f2a4e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125184#discussion_r644563913
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/acme-client/default.nix b/pkgs/tools/networking/acme-client/default.nix
> @@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
>    };
>  
>    nativeBuildInputs = [ pkg-config ];
> -  buildInputs = [ libbsd libressl ] ++ optional stdenv.isDarwin apple_sdk.sdk;
> +  buildInputs = [ libbsd libressl ];

Also remove the `apple_sdk` argument and the call from `top-level/all-packages.nix`.
