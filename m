From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib: Use Nix's static scope checking, fix error message, optimize
Date: Thu, 22 Oct 2020 10:54:53 +0000
Message-ID: <101139.rc510067728@nixpkgs.nixlore.dev>
In-Reply-To: <101139.patch.afa6c51f27fb@nixpkgs.nixlore.dev>
References: <101139@nixpkgs.nixlore.dev> <101139.patch.afa6c51f27fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101139#discussion_r510067728
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings-with-deps.nix b/lib/strings-with-deps.nix
> @@ -41,10 +41,15 @@ Usage:
> [...]
> +let
> +  inherit (lib)
> +    concatStringsSep
> +    head
> +    isAttrs
> +    listToAttrs
> +    tail
> +    ;

import list correct
