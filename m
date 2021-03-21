From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pure-maps: fix
Date: Sun, 21 Mar 2021 01:24:11 +0000
Message-ID: <117045.rc598204279@nixpkgs.nixlore.dev>
In-Reply-To: <117045.rc598182043@nixpkgs.nixlore.dev>
References: <117045@nixpkgs.nixlore.dev> <117045.rc598182043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117045#discussion_r598204279
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2640,6 +2640,8 @@ in {
>  
>    geojson-client = callPackage ../development/python-modules/geojson-client { };
>  
> +  geomag = callPackage ../development/python-modules/geomag { };

Yeah. The original 'upstream' hasn't been updated since 2014, so I'm inclined to consider it abandoned / unsupported, with the fork and the fork fork appearing to be maintained and updated versions of it, and thus a reasonable candidate to package as simply 'geomag' (In situations where upstream is still going and the fork has just decided to go in a different direction, I would be more opposed to the fork being the main package in nixpkgs).
