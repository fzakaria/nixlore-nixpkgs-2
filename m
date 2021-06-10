From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pleroma: init at 2.3.50
Date: Thu, 10 Jun 2021 19:08:05 +0000
Message-ID: <125934.rc649451447@nixpkgs.nixlore.dev>
In-Reply-To: <125934.patch.94a42e786e3d@nixpkgs.nixlore.dev>
References: <125934@nixpkgs.nixlore.dev> <125934.patch.94a42e786e3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125934#discussion_r649451447
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7867,7 +7867,7 @@ in
>  
>    tautulli = python3Packages.callPackage ../servers/tautulli { };
>  
> -  pleroma-otp = callPackage ../servers/pleroma-otp { };
> +  pleroma = callPackage ../servers/pleroma { };

We should add an entry to aliases.nix
