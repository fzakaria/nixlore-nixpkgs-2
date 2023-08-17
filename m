From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maizzle: use buildNpmPackage
Date: Thu, 17 Aug 2023 17:35:29 +0000
Message-ID: <249778.rc1297539557@nixpkgs.nixlore.dev>
In-Reply-To: <249778.rc1297523749@nixpkgs.nixlore.dev>
References: <249778@nixpkgs.nixlore.dev> <249778.rc1297523749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249778#discussion_r1297539557
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19532,6 +19532,8 @@ with pkgs;
>  
>    lurk = callPackage ../development/tools/lurk { };
>  
> +  maizzle-cli = callPackage ../development/tools/maizzle-cli { };

The npm package is called @maizzle/cli but the binary is called maizzle. I dont think there will be misunderstanding, calling it maizzle is fine IMO.
