From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] colloid: init at 2022-05-15
Date: Mon, 28 Aug 2023 04:47:10 +0000
Message-ID: <173069.rc1306901941@nixpkgs.nixlore.dev>
In-Reply-To: <173069.patch.d8d75bd87fe4@nixpkgs.nixlore.dev>
References: <173069@nixpkgs.nixlore.dev> <173069.patch.d8d75bd87fe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173069#discussion_r1306901941
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24596,6 +24596,8 @@ with pkgs;
>  
>    nordic = callPackage ../data/themes/nordic { };
>  
> +  colloid = callPackage ../data/themes/colloid { };

This doesn't seem alphabetical.
