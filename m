From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add roswell.
Date: Wed, 28 Apr 2021 12:15:48 +0000
Message-ID: <120763.rc622117401@nixpkgs.nixlore.dev>
In-Reply-To: <120763.patch.117315c7954d@nixpkgs.nixlore.dev>
References: <120763@nixpkgs.nixlore.dev> <120763.patch.117315c7954d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120763#discussion_r622117401
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11496,6 +11496,8 @@ in
>    sbcl_2_1_2 = callPackage ../development/compilers/sbcl/2.1.2.nix {};
>    sbcl = sbcl_2_1_2;
>  
> +  roswell = callPackage ../development/roswell/default.nix { };

Please move this package to another location like `pkgs/development/tools/roswell/default.nix` and adjust this line accordingly, `pkgs/development/roswell` is too high up for a single package IMO.
