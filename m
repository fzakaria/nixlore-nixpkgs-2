From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] SDL_compat: init at 1.2.52
Date: Thu, 19 May 2022 09:52:08 +0000
Message-ID: <172299.rc876856093@nixpkgs.nixlore.dev>
In-Reply-To: <172299.rc872509404@nixpkgs.nixlore.dev>
References: <172299@nixpkgs.nixlore.dev> <172299.rc872509404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172299#discussion_r876856093
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20418,13 +20418,17 @@ with pkgs;
>      autoreconfHook = buildPackages.autoreconfHook269;
>    };
>  
> -  SDL = callPackage ../development/libraries/SDL ({
> +  SDL_classic = callPackage ../development/libraries/SDL ({

classic is how upstream refers to it. Additionally, `SDL_compat` is *also* SDL v1.
