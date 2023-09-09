From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [23.05] nixos/gitlab: use git 2.41 for gitlab 16.3
Date: Sat, 09 Sep 2023 07:33:42 +0000
Message-ID: <253629.rc1320506301@nixpkgs.nixlore.dev>
In-Reply-To: <253629.rc1317447853@nixpkgs.nixlore.dev>
References: <253629@nixpkgs.nixlore.dev> <253629.rc1317447853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253629#discussion_r1320506301
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
> @@ -14,6 +14,20 @@ let
>                        else
>                          pkgs.postgresql_13;
>  
> +  # gitlab 16.3.0 requires git 2.41.0, but nixos 23.05 is at 2.40.1
> +  gitPackage = if

It doesn't compile
