From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] spr: init at 1.3.2
Date: Thu, 16 Jun 2022 21:49:49 +0000
Message-ID: <177936.rc899556331@nixpkgs.nixlore.dev>
In-Reply-To: <177936.r1009736241@nixpkgs.nixlore.dev>
References: <177936@nixpkgs.nixlore.dev> <177936.r1009736241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177936#discussion_r899556331
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16325,6 +16325,8 @@ with pkgs;
>  
>    spooles = callPackage ../development/libraries/science/math/spooles {};
>  
> +  spr= callPackage ../development/tools/spr {};

```suggestion
  spr = callPackage ../development/tools/spr {};
```
