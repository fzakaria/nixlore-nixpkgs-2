From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libjxl libhwy updates plus fixes
Date: Fri, 02 Dec 2022 01:47:26 +0000
Message-ID: <204030.rc1037715921@nixpkgs.nixlore.dev>
In-Reply-To: <204030.patch.95cb5587ab94@nixpkgs.nixlore.dev>
References: <204030@nixpkgs.nixlore.dev> <204030.patch.95cb5587ab94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204030#discussion_r1037715921
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libhwy/default.nix b/pkgs/development/libraries/libhwy/default.nix
> @@ -1,26 +1,16 @@
> [...]
> -      url = "https://github.com/google/highway/commit/8ccab40c2f931aca6004d175eec342cc60f6baec.patch";
> -      sha256 = "sha256-wlp5gIvK2+OlKtsZwxq/pXTbESkUtimHXaYDjcBzmQ0=";
> -    })
> -  ];
> -
>    nativeBuildInputs = [ cmake ninja ];
>  
>    # Required for case-insensitive filesystems ("BUILD" exists)

Can you fix line 20? I assume this should use sharedLibrary instead of library.

https://discourse.nixos.org/t/error-attribute-library-missing-upgrading-to-nixos-22-11/23643
