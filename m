From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] last-resort: init at 13.001
Date: Tue, 27 Apr 2021 11:25:03 +0000
Message-ID: <120729.rc621116244@nixpkgs.nixlore.dev>
In-Reply-To: <120729.patch.0f01e4f1b959@nixpkgs.nixlore.dev>
References: <120729@nixpkgs.nixlore.dev> <120729.patch.0f01e4f1b959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120729#discussion_r621116244
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5959,6 +5959,8 @@ in
>  
>    lalezar-fonts = callPackage ../data/fonts/lalezar-fonts { };
>  
> +  last-resort = callPackage ../data/fonts/last-resort {};

```suggestion
  last-resort = callPackage ../data/fonts/last-resort { };
```
