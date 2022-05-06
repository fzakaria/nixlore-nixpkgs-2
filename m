From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add forSystems
Date: Fri, 06 May 2022 22:38:32 +0000
Message-ID: <171864.rc867252327@nixpkgs.nixlore.dev>
In-Reply-To: <171864.rc867247856@nixpkgs.nixlore.dev>
References: <171864@nixpkgs.nixlore.dev> <171864.rc867247856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171864#discussion_r867252327
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/flakes.nix b/lib/flakes.nix
> @@ -19,4 +19,24 @@ rec {
> [...]
> +    nixpkgs from a given flake. The system architecture string for each set is
> +    available via the 'system' argument. The instantiated nixpkgs set is available
> +    via the 'pkgs' argument.
> +
> +    Type: forSystems :: [String] -> Flake -> ( String -> AttrSet -> t ) -> AttrSet
> +
> +    Example:
> +      nixpkgs.lib.forSystems

For me, this is about readability. The simplification you've provided whilst equivalent, is less readable, in my view. Since it is not a function with a name, or arguments with names that explain things in code.
