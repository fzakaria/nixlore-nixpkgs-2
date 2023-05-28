From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {xmake-core-sv,tbox,xmake}: init
Date: Sun, 28 May 2023 17:59:25 +0000
Message-ID: <233523.rc1208614258@nixpkgs.nixlore.dev>
In-Reply-To: <233523.patch.643a4d7e460f@nixpkgs.nixlore.dev>
References: <233523@nixpkgs.nixlore.dev> <233523.patch.643a4d7e460f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233523#discussion_r1208614258
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19432,6 +19434,10 @@ with pkgs;
>  
>    webdis = callPackage ../development/tools/database/webdis { };
>  
> +  xmake = callPackage ../development/tools/build-managers/xmake {
> +    luaPackages = pkgs.lua54Packages;

```suggestion
    luaPackages = lua54Packages;
```
