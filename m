From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncdu: default to v2
Date: Thu, 21 Jul 2022 19:21:13 +0000
Message-ID: <182303.rc927028410@nixpkgs.nixlore.dev>
In-Reply-To: <182303.patch.98367d2c61d1@nixpkgs.nixlore.dev>
References: <182303@nixpkgs.nixlore.dev> <182303.patch.98367d2c61d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182303#discussion_r927028410
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29260,7 +29260,7 @@ with pkgs;
>    netcoredbg = callPackage ../development/tools/misc/netcoredbg { };
>  
>    ncdu = callPackage ../tools/misc/ncdu { };
> -  ncdu_2 = callPackage ../tools/misc/ncdu_2 { };

can we keep `ncdu_2` and have `ncdu = ncdu_2`? this would not invalidate the config of people having ncdu_2
