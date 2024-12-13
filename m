From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openxr-hpp: init at 1.0.26
Date: Fri, 13 Dec 2024 18:42:11 +0000
Message-ID: <206491.rc1884343223@nixpkgs.nixlore.dev>
In-Reply-To: <206491.patch.9a0066b97318@nixpkgs.nixlore.dev>
References: <206491@nixpkgs.nixlore.dev> <206491.patch.9a0066b97318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206491#discussion_r1884343223
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24332,6 +24332,8 @@ with pkgs;
>  
>    openxr-loader = callPackage ../development/libraries/openxr-loader { };
>  
> +  openxr-hpp = callPackage ../development/libraries/openxr-hpp { };
> +

New packages should go to `pkgs/by-name` nowadays.

```suggestion
```
