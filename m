From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exodus: Fix "Failed to load GLES library"
Date: Sun, 31 Jul 2022 20:23:49 +0000
Message-ID: <184277.rc934035005@nixpkgs.nixlore.dev>
In-Reply-To: <184277.patch.1da6ebcac6eb@nixpkgs.nixlore.dev>
References: <184277@nixpkgs.nixlore.dev> <184277.patch.1da6ebcac6eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184277#discussion_r934035005
X-GitHub-Login: SuperSandro2000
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

Shouldn't this be auto extracted now?
