From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.bootstrapped-build: to replace pip
Date: Wed, 02 Dec 2020 19:43:10 +0000
Message-ID: <105714.rc534434732@nixpkgs.nixlore.dev>
In-Reply-To: <105714.patch.f77e33af39d8@nixpkgs.nixlore.dev>
References: <105714@nixpkgs.nixlore.dev> <105714.patch.f77e33af39d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105714#discussion_r534434732
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
> @@ -46,6 +46,15 @@ in rec {
>        };
>      } ./flit-build-hook.sh) {};
>  
> +  buildBuildHook = callPackage ({ build, wheel }:

That name is not that nice.
