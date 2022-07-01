From: "cocreature" <cocreature@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonotic: 0.8.2 -> 0.8.5
Date: Fri, 01 Jul 2022 18:14:23 +0000
Message-ID: <179829.rc912165401@nixpkgs.nixlore.dev>
In-Reply-To: <179829.rc912164693@nixpkgs.nixlore.dev>
References: <179829@nixpkgs.nixlore.dev> <179829.rc912164693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179829#discussion_r912165401
X-GitHub-Login: cocreature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xonotic/default.nix b/pkgs/games/xonotic/default.nix
> @@ -61,18 +61,9 @@ let
> [...]
>        url = "https://dl.xonotic.org/xonotic-${version}-source.zip";
> -      sha256 = "0axxw04fyz6jlfqd0kp7hdrqa0li31sx1pbipf2j5qp9wvqicsay";
> +      sha256 = "sha256-oagbpVqxUb8JdY5/WWFLLlFQ6EIkdT53lQvNB6KC6l0=";
>      };
>  
> -    patches = [
> -      # Fix to make darkplaces compile under GCC 11
> -      (fetchpatch {

good catch, dropped
