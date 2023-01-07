From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] splice.nix: add convenience functions
Date: Sat, 07 Jan 2023 15:37:00 +0000
Message-ID: <207652.rc1064016798@nixpkgs.nixlore.dev>
In-Reply-To: <207652.rc1056931831@nixpkgs.nixlore.dev>
References: <207652@nixpkgs.nixlore.dev> <207652.rc1056931831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207652#discussion_r1064016798
X-GitHub-Login: Artturin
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

it's fine the way it is with `pythonOnXForX`
