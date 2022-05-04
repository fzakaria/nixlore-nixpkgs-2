From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdepend: init at 2.10.3
Date: Wed, 04 May 2022 19:24:00 +0000
Message-ID: <170614.rc865204253@nixpkgs.nixlore.dev>
In-Reply-To: <170614.patch.ff4c5643e661@nixpkgs.nixlore.dev>
References: <170614@nixpkgs.nixlore.dev> <170614.patch.ff4c5643e661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170614#discussion_r865204253
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2376,6 +2376,8 @@ with pkgs;
>  
>    passExtensions = recurseIntoAttrs pass.extensions;
>  
> +  pdepend = callPackage ../development/php-packages/pdepend/default.nix { };

default.nix should be removed here
