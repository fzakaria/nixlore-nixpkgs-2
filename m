From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] taxi: init at 6.1.1
Date: Sat, 16 Jul 2022 19:06:31 +0000
Message-ID: <179375.rc922711357@nixpkgs.nixlore.dev>
In-Reply-To: <179375.patch.55a75ebc4487@nixpkgs.nixlore.dev>
References: <179375@nixpkgs.nixlore.dev> <179375.patch.55a75ebc4487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179375#discussion_r922711357
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10380,6 +10380,8 @@ in {
>  
>    tatsu = callPackage ../development/python-modules/tatsu { };
>  
> +  taxi = callPackage ../development/python-modules/taxi { };

If the package is a cli it does not need to be added to pythonPackages which allows us more freedom with overrides and options.
