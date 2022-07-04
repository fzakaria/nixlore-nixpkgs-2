From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6: 6.3.0 -> 6.3.1
Date: Mon, 04 Jul 2022 16:33:41 +0000
Message-ID: <178171.rc913141436@nixpkgs.nixlore.dev>
In-Reply-To: <178171.rc913052413@nixpkgs.nixlore.dev>
References: <178171@nixpkgs.nixlore.dev> <178171.rc913052413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178171#discussion_r913141436
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -34754,6 +34756,10 @@ with pkgs;
>  
>    nix-simple-deploy = callPackage ../tools/package-management/nix-simple-deploy { };
>  
> +  nix-build-profiler = callPackage ../development/python-modules/nix-build-profiler {
> +    inherit (python3Packages) buildPythonPackage psutil prefixed gnumake-tokenpool;
> +  };

thx. fixed by removing nix-build-profiler
