From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libosmpbf: remove
Date: Wed, 03 Mar 2021 16:57:20 +0000
Message-ID: <114997.rc586598644@nixpkgs.nixlore.dev>
In-Reply-To: <114997.patch.f6122b7e14f6@nixpkgs.nixlore.dev>
References: <114997@nixpkgs.nixlore.dev> <114997.patch.f6122b7e14f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114997#discussion_r586598644
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15494,7 +15494,7 @@ in
>  
>    libosmocore = callPackage ../applications/misc/libosmocore { };
>  
> -  libosmpbf = callPackage ../development/libraries/libosmpbf {};
> +  libosmpbf = throw ("libosmpbf has been removed because it is no longer required by osrm-backend");

Please move this to aliases.nix.
