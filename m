From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libepoxy: 1.5.4 -> 1.5.9
Date: Fri, 12 Nov 2021 02:55:47 +0000
Message-ID: <145039.rc747946893@nixpkgs.nixlore.dev>
In-Reply-To: <145039.rc744550821@nixpkgs.nixlore.dev>
References: <145039@nixpkgs.nixlore.dev> <145039.rc744550821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145039#discussion_r747946893
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/epoxy/default.nix b/pkgs/development/libraries/epoxy/default.nix
> @@ -1,41 +1,60 @@
> [...]
> +, libX11
>  }:
>  
> -with lib;
> +let
> +  inherit (lib) getLib optional optionalString;
>  
> +in

That doesn't change the fact that being specific about what we use makes it easier to read and understand. In any case, as we don't have a formal style guide, I'm doing it this way as I prefer it and there are no objective reasons not to.
