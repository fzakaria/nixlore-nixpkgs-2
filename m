From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptomator: 1.5.15 -> 1.6.4
Date: Thu, 20 Jan 2022 02:06:55 +0000
Message-ID: <150402.rc788292669@nixpkgs.nixlore.dev>
In-Reply-To: <150402.patch.db8459fed09e@nixpkgs.nixlore.dev>
References: <150402@nixpkgs.nixlore.dev> <150402.patch.db8459fed09e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150402#discussion_r788292669
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13234,6 +13234,7 @@ with pkgs;
>  
>    zulip-term = callPackage ../applications/networking/instant-messengers/zulip-term { };
>  
> +  zulu17 = callPackage ../development/compilers/zulu/17.nix { };
>    zulu8 = callPackage ../development/compilers/zulu/8.nix { };

```suggestion
  zulu8 = callPackage ../development/compilers/zulu/8.nix { };
  zulu17 = callPackage ../development/compilers/zulu/17.nix { };
```
