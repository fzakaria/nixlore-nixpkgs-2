From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] Improve c-ares packaging
Date: Fri, 14 Oct 2022 18:13:31 +0000
Message-ID: <191135.rc996015856@nixpkgs.nixlore.dev>
In-Reply-To: <191135.rc995999582@nixpkgs.nixlore.dev>
References: <191135@nixpkgs.nixlore.dev> <191135.rc995999582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191135#discussion_r996015856
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18032,7 +18032,13 @@ with pkgs;
>  
>    bzrtp = callPackage ../development/libraries/bzrtp { };
>  
> -  c-ares = callPackage ../development/libraries/c-ares { };
> +  c-ares = callPackage ../development/libraries/c-ares {
> +    inherit (buildPackages) cmake;

Oh, in the context of python-packages this would make sense but not all-packages.
