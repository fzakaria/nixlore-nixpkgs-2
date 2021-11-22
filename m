From: "ratsclub" <ratsclub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p2pool: init at 1.4
Date: Mon, 22 Nov 2021 13:47:12 +0000
Message-ID: <146623.rc754294046@nixpkgs.nixlore.dev>
In-Reply-To: <146623.rc754258019@nixpkgs.nixlore.dev>
References: <146623@nixpkgs.nixlore.dev> <146623.rc754258019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146623#discussion_r754294046
X-GitHub-Login: ratsclub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7940,6 +7940,8 @@ with pkgs;
>  
>    mtm = callPackage ../tools/misc/mtm { };
>  
> +  p2pool = callPackage ../applications/misc/p2pool { };

Is the place correct now? I'm a bit confused as there are packages that don't follow the alphabetic order correctly...
