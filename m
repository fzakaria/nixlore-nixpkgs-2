From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mold: init at 0.9.2
Date: Mon, 05 Jul 2021 23:58:06 +0000
Message-ID: <128889.rc664159740@nixpkgs.nixlore.dev>
In-Reply-To: <128889.patch.ae5be7302509@nixpkgs.nixlore.dev>
References: <128889@nixpkgs.nixlore.dev> <128889.patch.ae5be7302509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128889#discussion_r664159740
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13814,6 +13814,8 @@ in
>  
>    modd = callPackage ../development/tools/modd { };
>  
> +  mold = callPackage ../development/tools/mold { stdenv = llvmPackages_latest.stdenv; };

```suggestion
  mold = callPackage ../development/tools/mold {
    stdenv = llvmPackages_latest.stdenv;
  };
```
