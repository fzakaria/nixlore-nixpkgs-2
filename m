From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brewtarget: 2.3.1 -> 3.0.6
Date: Thu, 13 Jul 2023 15:51:41 +0000
Message-ID: <217648.rc1262756761@nixpkgs.nixlore.dev>
In-Reply-To: <217648.patch.2c9be9558273@nixpkgs.nixlore.dev>
References: <217648@nixpkgs.nixlore.dev> <217648.patch.2c9be9558273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217648#discussion_r1262756761
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2958,7 +2958,7 @@ with pkgs;
>  
>    brakeman = callPackage ../development/tools/analysis/brakeman { };
>  
> -  brewtarget = libsForQt5.callPackage ../applications/misc/brewtarget { } ;

Why?
