From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixelnuke: init 2019-05-19
Date: Fri, 23 Apr 2021 03:05:42 +0000
Message-ID: <119709.rc618907643@nixpkgs.nixlore.dev>
In-Reply-To: <119709.patch.881f3f44429e@nixpkgs.nixlore.dev>
References: <119709@nixpkgs.nixlore.dev> <119709.patch.881f3f44429e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119709#discussion_r618907643
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23577,6 +23577,8 @@ in
>        '' + (drv.postInstall or "");
>      });
>  
> +  pixelnuke = callPackage ../applications/graphics/pixelnuke {};

```suggestion
  pixelnuke = callPackage ../applications/graphics/pixelnuke { };
```
