From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [23.05] nixos/gitlab: use git 2.41 for gitlab 16.3
Date: Wed, 06 Sep 2023 15:12:40 +0000
Message-ID: <253629.rc1317447853@nixpkgs.nixlore.dev>
In-Reply-To: <253629.patch.23dc596670b8@nixpkgs.nixlore.dev>
References: <253629@nixpkgs.nixlore.dev> <253629.patch.23dc596670b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253629#discussion_r1317447853
X-GitHub-Login: ajs124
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

why not use https://gitlab.com/gitlab-org/git/-/tags/v2.41.0.gl1?
