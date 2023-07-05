From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bio-bigfile: init 1.07
Date: Wed, 05 Jul 2023 12:38:29 +0000
Message-ID: <186462.rc1253046788@nixpkgs.nixlore.dev>
In-Reply-To: <186462.patch.2b2c6f4c287c@nixpkgs.nixlore.dev>
References: <186462@nixpkgs.nixlore.dev> <186462.patch.2b2c6f4c287c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186462#discussion_r1253046788
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/kent/default.nix b/pkgs/applications/science/biology/kent/default.nix
> @@ -52,13 +52,17 @@ stdenv.mkDerivation rec {
>      chmod +x ./checkUmask.sh
>      ./checkUmask.sh
>  
> +    mkdir -p $NIX_BUILD_TOP/lib
> +    mkdir -p $NIX_BUILD_TOP/bin/x86_64
> +    mkdir -p $NIX_BUILD_TOP/inc

same here, we can combine this and most likely use relative paths instead
