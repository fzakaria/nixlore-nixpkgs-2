From: "rinigus" <rinigus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pure-maps: fix
Date: Sun, 21 Mar 2021 10:40:23 +0000
Message-ID: <117045.rc598258075@nixpkgs.nixlore.dev>
In-Reply-To: <117045.rc598182043@nixpkgs.nixlore.dev>
References: <117045@nixpkgs.nixlore.dev> <117045.rc598182043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117045#discussion_r598258075
X-GitHub-Login: rinigus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2640,6 +2640,8 @@ in {
>  
>    geojson-client = callPackage ../development/python-modules/geojson-client { };
>  
> +  geomag = callPackage ../development/python-modules/geomag { };

Not thrilled about it. As Pure Maps has been rewritten using C++ main(), I may switch to some other library for that info. Not the highest priority, but would prefer that than to start packaging someones outdated code which probably has functionality that I don't use. And, as a result, may have bugs that I am not hitting.
