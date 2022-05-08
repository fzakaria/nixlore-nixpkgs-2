From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mongodb: fixes build and sanitize package
Date: Sun, 08 May 2022 16:07:20 +0000
Message-ID: <172009.rc867511778@nixpkgs.nixlore.dev>
In-Reply-To: <172009.patch.f627a6fa08f6@nixpkgs.nixlore.dev>
References: <172009@nixpkgs.nixlore.dev> <172009.patch.f627a6fa08f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172009#discussion_r867511778
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22169,7 +22169,7 @@ with pkgs;
>    ;
>    mariadb = mariadb_106;
>  
> -  mongodb = hiPrio mongodb-3_4;
> +  mongodb = hiPrio mongodb-5_0;

I think it's a good idea to document the default version change in a changelog entry.
