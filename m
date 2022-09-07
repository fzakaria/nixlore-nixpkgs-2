From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freshrss: init at 1.20.0, tests and module
Date: Wed, 07 Sep 2022 21:25:14 +0000
Message-ID: <190172.rc965313107@nixpkgs.nixlore.dev>
In-Reply-To: <190172.patch.0b204f0c2894@nixpkgs.nixlore.dev>
References: <190172@nixpkgs.nixlore.dev> <190172.patch.0b204f0c2894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190172#discussion_r965313107
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22727,6 +22727,8 @@ with pkgs;
>  
>    freeradius = callPackage ../servers/freeradius { };
>  
> +  freshrss = callPackage ../servers/freshrss { };

Shouldn't it be here instead?
```suggestion
  freshrss = callPackage ../servers/web-apps/freshrss { };
```
