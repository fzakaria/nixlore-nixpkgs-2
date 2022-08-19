From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scikitimage: 0.18.3 -> 0.19.3 + broken packages
Date: Fri, 19 Aug 2022 17:25:15 +0000
Message-ID: <181972.rc950418991@nixpkgs.nixlore.dev>
In-Reply-To: <181972.r1079139978@nixpkgs.nixlore.dev>
References: <181972@nixpkgs.nixlore.dev> <181972.r1079139978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181972#discussion_r950418991
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1195,7 +1195,10 @@ in {
>  
>    basiciw = callPackage ../development/python-modules/basiciw { };
>  
> -  batchgenerators = callPackage ../development/python-modules/batchgenerators { };
> +  batchgenerators = callPackage ../development/python-modules/batchgenerators {



This is propagating
