From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nhentai: init -> 0.4.16
Date: Wed, 25 Aug 2021 23:23:57 +0000
Message-ID: <135489.rc696178133@nixpkgs.nixlore.dev>
In-Reply-To: <135489.patch.a2fd55f304ed@nixpkgs.nixlore.dev>
References: <135489@nixpkgs.nixlore.dev> <135489.patch.a2fd55f304ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135489#discussion_r696178133
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31602,6 +31603,8 @@ with pkgs;
>  
>    nar-serve = callPackage ../tools/nix/nar-serve { };
>  
> +  nhentai = callPackage ../applications/misc/nhentai { pythonPackages = python3Packages; };

```suggestion
  nhentai = callPackage ../applications/misc/nhentai { };
```
