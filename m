From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openroad: init at 2.0
Date: Fri, 20 Aug 2021 10:54:49 +0000
Message-ID: <134910.rc692856276@nixpkgs.nixlore.dev>
In-Reply-To: <134910.patch.1387ce732dd4@nixpkgs.nixlore.dev>
References: <134910@nixpkgs.nixlore.dev> <134910.patch.1387ce732dd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134910#discussion_r692856276
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30960,6 +30960,10 @@ with pkgs;
>  
>    openems = callPackage ../applications/science/electronics/openems { };
>  
> +  openroad = libsForQt5.callPackage ../applications/science/electronics/openroad {
> +    qtbase = qt5.qtbase;
> +  };

```suggestion
  openroad = libsForQt5.callPackage ../applications/science/electronics/openroad { };
```
