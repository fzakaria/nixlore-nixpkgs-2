From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.packageurl-python: init at 0.9.4
Date: Sun, 14 Mar 2021 19:24:35 +0000
Message-ID: <116325.rc593948176@nixpkgs.nixlore.dev>
In-Reply-To: <116325.rc593946638@nixpkgs.nixlore.dev>
References: <116325@nixpkgs.nixlore.dev> <116325.rc593946638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116325#discussion_r593948176
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4809,6 +4809,8 @@ in {
>  
>    oyaml = callPackage ../development/python-modules/oyaml { };
>  
> +  packageurl = callPackage ../development/python-modules/packageurl-python { };

The normalized PyPI name for both, so `packageurl-python`. This name is predictable and can be used by external tooling such as mach-nix.
