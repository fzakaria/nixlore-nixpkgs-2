From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p2pool: init at 1.4
Date: Mon, 22 Nov 2021 13:06:13 +0000
Message-ID: <146623.rc754258019@nixpkgs.nixlore.dev>
In-Reply-To: <146623.patch.4fa5db2775dd@nixpkgs.nixlore.dev>
References: <146623@nixpkgs.nixlore.dev> <146623.patch.4fa5db2775dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146623#discussion_r754258019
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

If the package is considered an "application", this is the wrong section.
Look for the comment at the top of `all-packages.nix`
