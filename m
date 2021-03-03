From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newt: python2 -> python3
Date: Wed, 03 Mar 2021 00:48:08 +0000
Message-ID: <114927.rc586020500@nixpkgs.nixlore.dev>
In-Reply-To: <114927.patch.4f69d569bbe3@nixpkgs.nixlore.dev>
References: <114927@nixpkgs.nixlore.dev> <114927.patch.4f69d569bbe3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114927#discussion_r586020500
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16090,7 +16090,7 @@ in
>  
>    newman = callPackage ../development/web/newman {};
>  
> -  newt = callPackage ../development/libraries/newt { };
> +  newt = callPackage ../development/libraries/newt { python = python3; };

Can we replace python in inputs with python3?
