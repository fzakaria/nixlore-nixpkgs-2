From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncdu: 1.16 -> 2.0
Date: Thu, 31 Mar 2022 07:39:11 +0000
Message-ID: <152163.rc839277317@nixpkgs.nixlore.dev>
In-Reply-To: <152163.patch.b153524b48e7@nixpkgs.nixlore.dev>
References: <152163@nixpkgs.nixlore.dev> <152163.patch.b153524b48e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152163#discussion_r839277317
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28170,6 +28170,7 @@ with pkgs;
>    netcoredbg = callPackage ../development/tools/misc/netcoredbg { };
>  
>    ncdu = callPackage ../tools/misc/ncdu { };
> +  ncdu2 = callPackage ../tools/misc/ncdu2 { };

```suggestion
  ncdu_2 = callPackage ../tools/misc/ncdu/2 { };
```
Unless the program is actually named ncdu2, the verison number should be sperated by underscore IIRC.
