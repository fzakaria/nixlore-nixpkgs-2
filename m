From: "lovek323" <lovek323@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tintin: remove due to lack of maintainers
Date: Sat, 30 Apr 2022 23:34:44 +0000
Message-ID: <170990.rc862405457@nixpkgs.nixlore.dev>
In-Reply-To: <170990.rc862327691@nixpkgs.nixlore.dev>
References: <170990@nixpkgs.nixlore.dev> <170990.rc862327691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170990#discussion_r862405457
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32191,7 +32191,7 @@ with pkgs;
>  
>    tibia = pkgsi686Linux.callPackage ../games/tibia { };
>  
> -  tintin = callPackage ../games/tintin { };
> +  tintin = throw "tintin has been removed due to lack of maintainers";

Apologies – I didn't see this for some reason before I merged. Should I put in another PR to fix this?
