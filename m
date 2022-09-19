From: "ursi" <ursi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add filterFiles to lib and lib.sources
Date: Mon, 19 Sep 2022 20:55:38 +0000
Message-ID: <188301.rc974682689@nixpkgs.nixlore.dev>
In-Reply-To: <188301.rc969435495@nixpkgs.nixlore.dev>
References: <188301@nixpkgs.nixlore.dev> <188301.rc969435495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188301#discussion_r974682689
X-GitHub-Login: ursi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/sources.nix b/lib/sources.nix
> @@ -229,6 +229,42 @@ let
> [...]
> +    derivation.
> +
> +    Type: sourceLike -> (String -> Bool) -> Source
> +
> +    Example:
> +      filterFiles ./. (lib.hasSuffix ".html")
> +  */
> +  filterFiles = src: filter:

Oops, I meant to copy the order of `filterSource`, but it seems I swapped them.
