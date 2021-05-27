From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zthrottle: init
Date: Thu, 27 May 2021 01:46:54 +0000
Message-ID: <124523.rc640231744@nixpkgs.nixlore.dev>
In-Reply-To: <124523.patch.4fc765ed03ea@nixpkgs.nixlore.dev>
References: <124523@nixpkgs.nixlore.dev> <124523.patch.4fc765ed03ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124523#discussion_r640231744
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31643,5 +31643,7 @@ in
>  
>    xcolor = callPackage ../tools/graphics/xcolor { };
>  
> +  zthrottle = callPackage ../tools/misc/zthrottle {};

```suggestion
  zthrottle = callPackage ../tools/misc/zthrottle { };
```
