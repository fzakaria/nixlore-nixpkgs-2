From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncdu: default to v2
Date: Thu, 21 Jul 2022 20:54:00 +0000
Message-ID: <182303.rc927094837@nixpkgs.nixlore.dev>
In-Reply-To: <182303.rc927028410@nixpkgs.nixlore.dev>
References: <182303@nixpkgs.nixlore.dev> <182303.rc927028410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182303#discussion_r927094837
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29260,7 +29260,7 @@ with pkgs;
>    netcoredbg = callPackage ../development/tools/misc/netcoredbg { };
>  
>    ncdu = callPackage ../tools/misc/ncdu { };
> -  ncdu_2 = callPackage ../tools/misc/ncdu_2 { };

If, please move it to aliases.
