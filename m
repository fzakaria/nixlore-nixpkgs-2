From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: rename name to pname&version
Date: Wed, 23 Mar 2022 02:00:31 +0000
Message-ID: <165297.rc832772249@nixpkgs.nixlore.dev>
In-Reply-To: <165297.patch.3bc519625207@nixpkgs.nixlore.dev>
References: <165297@nixpkgs.nixlore.dev> <165297.patch.3bc519625207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165297#discussion_r832772249
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/scilab-bin/default.nix b/pkgs/applications/science/math/scilab-bin/default.nix
> @@ -1,11 +1,9 @@
> [...]
>  let
> -  name = "scilab-bin-${ver}";
> +  version = "6.1.1";
>  
> -  ver = "6.1.1";
> -
> -  badArch = throw "${name} requires i686-linux or x86_64-linux";
> +  badArch = throw "scilab-bin-${version} requires i686-linux or x86_64-linux";

```suggestion
  badArch = throw "scilab-bin requires i686-linux or x86_64-linux";
```
