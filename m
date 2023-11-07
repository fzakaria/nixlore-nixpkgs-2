From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] preload: init at 0.6.4
Date: Tue, 07 Nov 2023 03:11:04 +0000
Message-ID: <260902.rc1384315044@nixpkgs.nixlore.dev>
In-Reply-To: <260902.r1716724112@nixpkgs.nixlore.dev>
References: <260902@nixpkgs.nixlore.dev> <260902.r1716724112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260902#discussion_r1384315044
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12327,6 +12327,8 @@ with pkgs;
>  
>    pr-tracker = callPackage ../servers/pr-tracker { };
>  
> +  preload = callPackage ../misc/preload { };

please move to `pkgs/by-name` and remove this line
