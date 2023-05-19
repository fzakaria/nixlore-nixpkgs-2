From: "JonBoyleCoding" <JonBoyleCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vpuppr: init at 0.9.0
Date: Fri, 19 May 2023 18:59:43 +0000
Message-ID: <229281.rc1199281551@nixpkgs.nixlore.dev>
In-Reply-To: <229281.rc1199169762@nixpkgs.nixlore.dev>
References: <229281@nixpkgs.nixlore.dev> <229281.rc1199169762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229281#discussion_r1199281551
X-GitHub-Login: JonBoyleCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13410,6 +13410,8 @@ with pkgs;
>  
>    vpn-slice = python3Packages.callPackage ../tools/networking/vpn-slice { };
>  
> +  vpuppr-bin = callPackage ../applications/graphics/vpuppr-bin { };

I accidentally squashed the commit without thinking - you can find the changes in my forced update under line 109 of the init commit.
