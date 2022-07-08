From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gfold: 4.0.0 -> 4.0.1
Date: Fri, 08 Jul 2022 16:58:55 +0000
Message-ID: <180546.rc916994466@nixpkgs.nixlore.dev>
In-Reply-To: <180546.rc916982196@nixpkgs.nixlore.dev>
References: <180546@nixpkgs.nixlore.dev> <180546.rc916982196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180546#discussion_r916994466
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/gfold/default.nix b/pkgs/applications/version-management/git-and-tools/gfold/default.nix
> @@ -10,21 +10,18 @@
>  , testers
>  }:
>  
> -let
> +rustPlatform.buildRustPackage rec {

Ok I'll drop my suggestions then.
