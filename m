From: "sven-of-cord" <sven-of-cord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spr: init at 1.3.2
Date: Sat, 18 Jun 2022 22:14:06 +0000
Message-ID: <178168.rc901021395@nixpkgs.nixlore.dev>
In-Reply-To: <178168.rc901015412@nixpkgs.nixlore.dev>
References: <178168@nixpkgs.nixlore.dev> <178168.rc901015412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178168#discussion_r901021395
X-GitHub-Login: sven-of-cord
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16341,6 +16341,8 @@ with pkgs;
>  
>    spooles = callPackage ../development/libraries/science/math/spooles {};
>  
> +  spr = callPackage ../development/tools/spr {};

Hi @SuperSandro2000!

Thanks for your help.

I have integrated your suggested change. Not sure what the preferred way of doing this is, I have just amended the commit and force-pushed the change to GitHub. Hope that's okay.
