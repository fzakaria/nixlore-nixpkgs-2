From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] taler-exchange: 0.8.1 -> 0.8.5 and taler-merchant: 0.8.0 -> 0.8.3
Date: Wed, 13 Apr 2022 10:22:20 +0000
Message-ID: <140477.rc849324187@nixpkgs.nixlore.dev>
In-Reply-To: <140477.patch.58d45b87e2d0@nixpkgs.nixlore.dev>
References: <140477@nixpkgs.nixlore.dev> <140477.patch.58d45b87e2d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140477#discussion_r849324187
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10188,7 +10188,7 @@ with pkgs;
>  
>    tagtime = callPackage ../applications/misc/tagtime { };
>  
> -  inherit (callPackages ../applications/networking/taler { })
> +  inherit (callPackages ../applications/networking/taler { jinja2 = python39Packages.jinja2;})

```suggestion
  inherit (callPackages ../applications/networking/taler { })
```
