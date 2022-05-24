From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apc-temp-fetch: init at 0.0.1
Date: Tue, 24 May 2022 22:42:00 +0000
Message-ID: <166409.rc881031657@nixpkgs.nixlore.dev>
In-Reply-To: <166409@nixpkgs.nixlore.dev>
References: <166409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166409#discussion_r881031657
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -571,6 +571,8 @@ in {
>  
>    apcaccess = callPackage ../development/python-modules/apcaccess { };
>  
> +  apc-temp-fetch = callPackage ../development/python-modules/apc-temp-fetch { };

If it is not used as a dependency in other packages we don't need or want this entry to be more free what we do with the package.
