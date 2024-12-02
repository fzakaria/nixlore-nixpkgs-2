From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Mon, 02 Dec 2024 16:35:45 +0000
Message-ID: <234651.rc1866183055@nixpkgs.nixlore.dev>
In-Reply-To: <234651.patch.2439ead79150@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.patch.2439ead79150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1866183055
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -661,4 +662,196 @@ rec {
> [...]
> +    # Examples
> +
> +    :::{.example}
> +    ## `lib.customisation.extendMkDerivation` usage example
> +    ```nix-shell
> +    mkLocalDerivation = lib.extendMkDerivation { } pkgs.stdenv.mkDerivation (finalAttrs:
> +      args@{ preferLocalBuild ? true, allowSubstitute ? false, ... }:
> +      { inherit preferLocalBuild allowSubstitute; })

Format this with `nixfmt` please
