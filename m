From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spicedb/zed: init at 1.11.0/0.4.4
Date: Fri, 05 Aug 2022 07:29:45 +0000
Message-ID: <184835.rc938527426@nixpkgs.nixlore.dev>
In-Reply-To: <184835.patch.58ca06ca1b03@nixpkgs.nixlore.dev>
References: <184835@nixpkgs.nixlore.dev> <184835.patch.58ca06ca1b03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184835#discussion_r938527426
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13517,6 +13517,9 @@ with pkgs;
>  
>    remarkable2-toolchain = callPackage ../development/tools/misc/remarkable/remarkable2-toolchain { };
>  
> +  spicedb     = callPackage ../servers/spicedb { };

```suggestion
  spicedb = callPackage ../servers/spicedb { };
```
Maybe it is not necessary to align the equal sign, just a suggestion.
