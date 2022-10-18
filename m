From: "Minion3665" <Minion3665@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] polymc,prismlauncher: replace PolyMC with PrismLauncher
Date: Tue, 18 Oct 2022 18:25:57 +0000
Message-ID: <196624.rc998576336@nixpkgs.nixlore.dev>
In-Reply-To: <196624.rc998573243@nixpkgs.nixlore.dev>
References: <196624@nixpkgs.nixlore.dev> <196624.rc998573243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196624#discussion_r998576336
X-GitHub-Login: Minion3665
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/prismlauncher/default.nix b/pkgs/games/prismlauncher/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +      owner = "PrismLauncher";
> +      repo = "PrismLauncher";
> +      rev = "243600b75babc636bdd1ac0dc8fd5fa4a2db1a0c";
> +      sha256 = "sha256-cDwa6NeZew+MubtRmUViLA8gUaoH3AMxD9PdQcgSgSU=";
> +    };
> +
> +    nativeBuildInputs = [extra-cmake-modules tomlplusplus ghc_filesystem cmake file jdk wrapQtAppsHook];
> +    buildInputs = [qtbase zlib quazip];

Which style-guide to use is already mentioned up here: https://github.com/NixOS/nixpkgs/pull/196624#discussion_r998543473

alejandra doesn't format like that, if we switch to nixpkgs-fmt I have no doubt that the formatting will change
