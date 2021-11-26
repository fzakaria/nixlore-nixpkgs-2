From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [21.11] nixStable: 2.4 -> 2.3.16
Date: Fri, 26 Nov 2021 18:02:11 +0000
Message-ID: <147511.rc757649635@nixpkgs.nixlore.dev>
In-Reply-To: <147511.patch.e9985da66c1d@nixpkgs.nixlore.dev>
References: <147511@nixpkgs.nixlore.dev> <147511.patch.e9985da66c1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147511#discussion_r757649635
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -600,7 +600,7 @@ mapAliases ({
>    nilfs_utils = nilfs-utils; # added 2018-04-25
>    nix-direnv-flakes = nix-direnv;
>    nix-review = nixpkgs-review; # added 2019-12-22
> -  nixFlakes = nixStable; # added 2021-05-21
> +  nixFlakes = nixUnstable; # added 2021-05-21

Why not `nix_2_4` :thinking: ?
