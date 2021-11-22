From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/modules: Add moduleType parameter
Date: Mon, 22 Nov 2021 15:40:52 +0000
Message-ID: <147000.rc754398837@nixpkgs.nixlore.dev>
In-Reply-To: <147000.patch.d464ccfdd9e1@nixpkgs.nixlore.dev>
References: <147000@nixpkgs.nixlore.dev> <147000.patch.d464ccfdd9e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147000#discussion_r754398837
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -154,7 +159,9 @@ rec {
>          let collected = collectModules
>            (specialArgs.modulesPath or "")
>            (modules ++ [ internalModule ])
> -          ({ inherit lib options config specialArgs; } // specialArgs);
> +          ({
> +            inherit lib options config specialArgs;
> +           } // specialArgs);

Is this reformat intentional or a result from an intermediate change?
