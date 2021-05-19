From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mercantile: init at 1.2.1
Date: Wed, 19 May 2021 00:41:45 +0000
Message-ID: <123592.rc634839251@nixpkgs.nixlore.dev>
In-Reply-To: <123592.patch.e0dbeb033494@nixpkgs.nixlore.dev>
References: <123592@nixpkgs.nixlore.dev> <123592.patch.e0dbeb033494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123592#discussion_r634839251
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4173,6 +4173,8 @@ in {
>      python3Packages = self;
>    });
>  
> +  mercantile = callPackage ../development/python-modules/mercantile { };

should be above `mercurial`
