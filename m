From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maizzle: use buildNpmPackage
Date: Thu, 17 Aug 2023 17:22:54 +0000
Message-ID: <249778.rc1297523749@nixpkgs.nixlore.dev>
In-Reply-To: <249778.patch.c257530557b9@nixpkgs.nixlore.dev>
References: <249778@nixpkgs.nixlore.dev> <249778.patch.c257530557b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249778#discussion_r1297523749
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19532,6 +19532,8 @@ with pkgs;
>  
>    lurk = callPackage ../development/tools/lurk { };
>  
> +  maizzle-cli = callPackage ../development/tools/maizzle-cli { };

Should this be
```suggestion
  maizzle = callPackage ../development/tools/maizzle { };
```
?
