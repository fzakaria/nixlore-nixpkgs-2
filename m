From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydra-unstable: 2022-02-07 -> 2022-05-03
Date: Mon, 23 May 2022 06:28:33 +0000
Message-ID: <173218.rc879065335@nixpkgs.nixlore.dev>
In-Reply-To: <173218.rc873365802@nixpkgs.nixlore.dev>
References: <173218@nixpkgs.nixlore.dev> <173218.rc873365802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173218#discussion_r879065335
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17864,7 +17864,7 @@ with pkgs;
>  
>    hwloc = callPackage ../development/libraries/hwloc {};
>  
> -  hydra_unstable = callPackage ../development/tools/misc/hydra/unstable.nix { nix = nixVersions.nix_2_6; };
> +  hydra_unstable = callPackage ../development/tools/misc/hydra/unstable.nix { };

> Note that the latest version of hydra in this patchset doesn't work with nix_2_4 or nix_2_8 (test failures), so I picked nix_2_6 

It was explained in the prior pr.
