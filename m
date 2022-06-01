From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sm64ex-coop: init at 0.pre+date=2022-05-14
Date: Wed, 01 Jun 2022 23:14:12 +0000
Message-ID: <174759.rc887371310@nixpkgs.nixlore.dev>
In-Reply-To: <174759.rc886873527@nixpkgs.nixlore.dev>
References: <174759@nixpkgs.nixlore.dev> <174759.rc886873527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174759#discussion_r887371310
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/sm64ex/default.nix b/pkgs/games/sm64ex/default.nix
> @@ -1,71 +1,55 @@
> [...]
> +
> +    meta = {
> +      homepage = "https://github.com/djoslin0/sm64ex-coop";
> +      description = "Super Mario 64 online co-op mod, forked from sm64ex";
> +    };
>    };
> -}
> +}.${branch}

Huh... Yeah, makes sense.

Maybe it would be better to split those two derivations them, having `sm64ex/default.nix` to be the original derivation and `sm64ex/coop.nix` to be the new one.

WDYT @IvarWithoutBones?
