From: "Craftzman7" <Craftzman7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exodus: Fix "Failed to load GLES library"
Date: Mon, 01 Aug 2022 21:19:20 +0000
Message-ID: <184277.rc934928206@nixpkgs.nixlore.dev>
In-Reply-To: <184277.rc934035005@nixpkgs.nixlore.dev>
References: <184277@nixpkgs.nixlore.dev> <184277.rc934035005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184277#discussion_r934928206
X-GitHub-Login: Craftzman7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/exodus/default.nix b/pkgs/applications/blockchains/exodus/default.nix
> @@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
>  
>    sourceRoot = ".";
>    unpackCmd = ''
> -      ${unzip}/bin/unzip "$src" -x "Exodus*/lib*so"
> +      ${unzip}/bin/unzip "$src"

> Shouldn't this be auto extracted now?

All fixed up now. Looks like ofborg had an issue testing it.
