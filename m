From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnu-shepherd: init at 0.8.1
Date: Fri, 31 Dec 2021 18:18:06 +0000
Message-ID: <152982.rc777041917@nixpkgs.nixlore.dev>
In-Reply-To: <152982.patch.ed8962a61467@nixpkgs.nixlore.dev>
References: <152982@nixpkgs.nixlore.dev> <152982.patch.ed8962a61467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152982#discussion_r777041917
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5927,6 +5927,8 @@ with pkgs;
>  
>    gnuapl = callPackage ../development/interpreters/gnu-apl { };
>  
> +  gnu_shepherd = callPackage ../misc/gnu_shepherd { };

```suggestion
  gnu-shepherd = callPackage ../misc/gnu-shepherd { };
```

should match pname
