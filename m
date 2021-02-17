From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zerobin: update to v1.0.5
Date: Wed, 17 Feb 2021 15:34:43 +0000
Message-ID: <98734.rc577711747@nixpkgs.nixlore.dev>
In-Reply-To: <98734.rc571695751@nixpkgs.nixlore.dev>
References: <98734@nixpkgs.nixlore.dev> <98734.rc571695751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98734#discussion_r577711747
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25866,6 +25866,8 @@ in
>  
>    zathura = callPackage ../applications/misc/zathura { };
>  
> +  zerobin = python3Packages.callPackage ../applications/networking/zerobin { };

@doronbehar I've changed as you suggested, and rebased after changes from a6ce00c50c36624fec06b2b756a766d4d0f4a888
