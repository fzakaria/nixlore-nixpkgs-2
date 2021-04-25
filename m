From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fastnlo_toolkit: 2.3.1pre-2402 -> 2.3.1pre-2411, enable python, rename
Date: Sun, 25 Apr 2021 09:24:05 +0000
Message-ID: <120524.rc619782752@nixpkgs.nixlore.dev>
In-Reply-To: <120524.patch.91cee86221bb@nixpkgs.nixlore.dev>
References: <120524@nixpkgs.nixlore.dev> <120524.patch.91cee86221bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120524#discussion_r619782752
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29550,7 +29550,9 @@ in
>  
>    fastjet-contrib = callPackage ../development/libraries/physics/fastjet-contrib { };
>  
> -  fastnlo = callPackage ../development/libraries/physics/fastnlo { };
> +  fastnlo_toolkit = callPackage ../development/libraries/physics/fastnlo_toolkit {
> +    python = null;

Please use a booleanFlag instead.
