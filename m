From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] splice.nix: add convenience functions
Date: Sun, 25 Dec 2022 10:27:44 +0000
Message-ID: <207652.rc1056931831@nixpkgs.nixlore.dev>
In-Reply-To: <207652.patch.58fa78077c93@nixpkgs.nixlore.dev>
References: <207652@nixpkgs.nixlore.dev> <207652.patch.58fa78077c93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207652#discussion_r1056931831
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
> @@ -71,9 +70,7 @@
>              overrides
>            ]);
>            aliases = self: super: lib.optionalAttrs config.allowAliases (import ../../../top-level/python-aliases.nix lib self super);
> -        in lib.makeScopeWithSplicing
> -          splicePackages
> -          newScope
> +        in makeScopeWithSplicing
>            otherSplices

I think `topProjectedSpliced` can be used here as well.
