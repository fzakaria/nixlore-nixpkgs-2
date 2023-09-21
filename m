From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ratarmount: init at 0.14.0
Date: Thu, 21 Sep 2023 22:23:21 +0000
Message-ID: <253711.rc1333655958@nixpkgs.nixlore.dev>
In-Reply-To: <253711.patch.5e6a8a643be8@nixpkgs.nixlore.dev>
References: <253711@nixpkgs.nixlore.dev> <253711.patch.5e6a8a643be8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253711#discussion_r1333655958
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9354,6 +9354,8 @@ with pkgs;
>  
>    incron = callPackage ../tools/system/incron { };
>  
> +  indexed_bzip2 = with python3Packages; toPythonApplication indexed_bzip2;

Seems like the `_` -> `-` didn't get applied here. Perhaps this is the cause of the eval failure?
