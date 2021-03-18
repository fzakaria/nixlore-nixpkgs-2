From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] perlPackages.Mojolicious: 8.71 -> 9.10
Date: Thu, 18 Mar 2021 08:46:45 +0000
Message-ID: <114065.rc596654689@nixpkgs.nixlore.dev>
In-Reply-To: <114065.patch.9876b66d7b59@nixpkgs.nixlore.dev>
References: <114065@nixpkgs.nixlore.dev> <114065.patch.9876b66d7b59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114065#discussion_r596654689
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -13540,10 +13540,10 @@ let
>  
>    MojoliciousPluginAssetPack = buildPerlPackage {
>      pname = "Mojolicious-Plugin-AssetPack";
> -    version = "2.10";
> +    version = "2.11";

```suggestion
    version = "2.13";
```
