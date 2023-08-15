From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-plugins: 11.0.0 -> 12.0.0
Date: Tue, 15 Aug 2023 00:12:11 +0000
Message-ID: <249115.rc1294075721@nixpkgs.nixlore.dev>
In-Reply-To: <249115.patch.65cbebcb81ce@nixpkgs.nixlore.dev>
References: <249115@nixpkgs.nixlore.dev> <249115.patch.65cbebcb81ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249115#discussion_r1294075721
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23984,9 +23984,7 @@ with pkgs;
>    ngtcp2 = callPackage ../development/libraries/ngtcp2 { };
>    ngtcp2-gnutls = callPackage ../development/libraries/ngtcp2/gnutls.nix { };
>  
> -  nix-plugins = callPackage ../development/libraries/nix-plugins {
> -    nix = nixVersions.nix_2_16;

We should keep the pin but bump it to 2_17, as otherwise it would still break some other day.
