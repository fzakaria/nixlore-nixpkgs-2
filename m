From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kikit and kicad package set
Date: Fri, 01 Sep 2023 19:41:04 +0000
Message-ID: <249464.rc1313441784@nixpkgs.nixlore.dev>
In-Reply-To: <249464.patch.d0bec347c4b2@nixpkgs.nixlore.dev>
References: <249464@nixpkgs.nixlore.dev> <249464.patch.d0bec347c4b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249464#discussion_r1313441784
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
> @@ -11,13 +13,16 @@
> [...]
>  
>  , pname ? "kicad"
>  , stable ? true
>  , withNgspice ? !stdenv.isDarwin
>  , libngspice
>  , withScripting ? true
>  , python3
> +, thirdPartyPackages ? [ ]

some explanation on how to use the `thirdPartyPackages` input seems like a good idea
maybe similar to the comment about how to use the `srcs` input?
(and maybe a recommended way to discover which packages of use are available?)
