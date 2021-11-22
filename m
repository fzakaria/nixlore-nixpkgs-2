From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p2pool: init at 1.4
Date: Mon, 22 Nov 2021 16:18:32 +0000
Message-ID: <146623.rc754434445@nixpkgs.nixlore.dev>
In-Reply-To: <146623.rc754258019@nixpkgs.nixlore.dev>
References: <146623@nixpkgs.nixlore.dev> <146623.rc754258019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146623#discussion_r754434445
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7940,6 +7940,8 @@ with pkgs;
>  
>    mtm = callPackage ../tools/misc/mtm { };
>  
> +  p2pool = callPackage ../applications/misc/p2pool { };

Looks good!
