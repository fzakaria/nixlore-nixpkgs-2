From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tintin: remove due to lack of maintainers
Date: Sat, 30 Apr 2022 08:00:51 +0000
Message-ID: <170990.rc862327691@nixpkgs.nixlore.dev>
In-Reply-To: <170990.patch.58eae5a47e40@nixpkgs.nixlore.dev>
References: <170990@nixpkgs.nixlore.dev> <170990.patch.58eae5a47e40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170990#discussion_r862327691
X-GitHub-Login: bobby285271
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

Maybe `pkgs/top-level/aliases.nix` is a better choice for this line?
