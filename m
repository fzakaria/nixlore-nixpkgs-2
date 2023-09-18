From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] vtk_8: remove
Date: Mon, 18 Sep 2023 16:59:40 +0000
Message-ID: <255928.rc1329037764@nixpkgs.nixlore.dev>
In-Reply-To: <255928.patch.f110cccd04ab@nixpkgs.nixlore.dev>
References: <255928@nixpkgs.nixlore.dev> <255928.patch.f110cccd04ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255928#discussion_r1329037764
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24461,9 +24457,6 @@ with pkgs;
>      python = python3;
>    };
>  
> -  opencascade = callPackage ../development/libraries/opencascade {

Will break eval without aliases https://github.com/NixOS/nixpkgs/blob/1774d07242995050d2d8a91cb4da0855eac2e472/pkgs/applications/science/physics/elmerfem/default.nix#L1
