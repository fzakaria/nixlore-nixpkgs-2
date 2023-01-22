From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noto-fonts: 20201206-phase3 -> 23.4.1
Date: Sun, 22 Jan 2023 00:56:28 +0000
Message-ID: <211672.rc1083374567@nixpkgs.nixlore.dev>
In-Reply-To: <211672.rc1083370629@nixpkgs.nixlore.dev>
References: <211672@nixpkgs.nixlore.dev> <211672.rc1083370629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211672#discussion_r1083374567
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/noto-fonts/default.nix b/pkgs/data/fonts/noto-fonts/default.nix
> @@ -24,48 +24,58 @@ let
> [...]
>        };
>  
>        _variants = map (variant: builtins.replaceStrings [ " " ] [ "" ] variant) variants;
>  
>        installPhase = ''
> -        # We copy in reverse preference order -- unhinted first, then
> -        # hinted -- to get the "best" version of each font while
> +        # We check avaibility in order of variable -> otf -> ttf

fixed
