From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodejs: corepack wrappers package
Date: Wed, 09 Aug 2023 11:38:18 +0000
Message-ID: <244646.rc1288351674@nixpkgs.nixlore.dev>
In-Reply-To: <244646.patch.00de2104fc10@nixpkgs.nixlore.dev>
References: <244646@nixpkgs.nixlore.dev> <244646.patch.00de2104fc10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244646#discussion_r1288351674
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9864,6 +9864,8 @@ with pkgs;
>    nodenv = callPackage ../development/tools/nodenv { };
>  
>    nodejs = hiPrio nodejs_18;
> +  corepack = hiPrio (callPackage ../development/web/nodejs/corepack.nix {
> +    nodejs = nodejs; });

```suggestion
  corepack = hiPrio (callPackage ../development/web/nodejs/corepack.nix { });
```
