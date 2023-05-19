From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vpuppr: init at 0.9.0
Date: Fri, 19 May 2023 16:46:48 +0000
Message-ID: <229281.rc1199169762@nixpkgs.nixlore.dev>
In-Reply-To: <229281.patch.5be920fe55b9@nixpkgs.nixlore.dev>
References: <229281@nixpkgs.nixlore.dev> <229281.patch.5be920fe55b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229281#discussion_r1199169762
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13410,6 +13410,8 @@ with pkgs;
>  
>    vpn-slice = python3Packages.callPackage ../tools/networking/vpn-slice { };
>  
> +  vpuppr-bin = callPackage ../applications/graphics/vpuppr-bin { };

```suggestion
  vpuppr = callPackage ../applications/graphics/vpuppr { };
```
Please use [source provenance](https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/meta.chapter.md#source-provenance-sec-meta-sourceprovenance) instead.
