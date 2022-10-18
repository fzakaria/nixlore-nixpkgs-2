From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] polymc,prismlauncher: replace PolyMC with PrismLauncher
Date: Tue, 18 Oct 2022 18:48:28 +0000
Message-ID: <196624.rc998594889@nixpkgs.nixlore.dev>
In-Reply-To: <196624.rc998573243@nixpkgs.nixlore.dev>
References: <196624@nixpkgs.nixlore.dev> <196624.rc998573243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196624#discussion_r998594889
X-GitHub-Login: SuperSandro2000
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

I am not aware of any rule that moves header only libraries to nativeBuildInputs. As far as I am aware it should go to buildInputs. and aljandra is incomaptible with nixpkgs.
