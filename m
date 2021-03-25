From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] Python: be explicit on whether it is python2 or python3 that is used
Date: Thu, 25 Mar 2021 15:25:17 +0000
Message-ID: <117593.rc601592154@nixpkgs.nixlore.dev>
In-Reply-To: <117593.patch.7686edc5ae72@nixpkgs.nixlore.dev>
References: <117593@nixpkgs.nixlore.dev> <117593.patch.7686edc5ae72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117593#discussion_r601592154
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14131,8 +14131,6 @@ in
>      autoreconfHook = buildPackages.autoreconfHook269;
>    };
>  
> -  gdal_1_11 = callPackage ../development/libraries/gdal/gdal-1_11.nix { };

https://github.com/NixOS/nixpkgs/pull/117587
