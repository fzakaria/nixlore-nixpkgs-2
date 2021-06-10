From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pleroma: init at 2.3.50
Date: Thu, 10 Jun 2021 20:27:04 +0000
Message-ID: <125934.rc649503873@nixpkgs.nixlore.dev>
In-Reply-To: <125934.rc649451447@nixpkgs.nixlore.dev>
References: <125934@nixpkgs.nixlore.dev> <125934.rc649451447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125934#discussion_r649503873
X-GitHub-Login: ghost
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

It's not really the same package and I doubt anyone used the package directly, but sure, adding it won't hurt either
