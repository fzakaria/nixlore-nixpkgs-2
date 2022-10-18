From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] polymc,prismlauncher: replace PolyMC with PrismLauncher
Date: Tue, 18 Oct 2022 19:52:51 +0000
Message-ID: <196624.rc998646902@nixpkgs.nixlore.dev>
In-Reply-To: <196624.rc998595217@nixpkgs.nixlore.dev>
References: <196624@nixpkgs.nixlore.dev> <196624.rc998595217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196624#discussion_r998646902
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/prismlauncher/default.nix b/pkgs/games/prismlauncher/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +  quazip,
> +  glfw,
> +  openal,
> +  extra-cmake-modules,
> +  tomlplusplus,
> +  ghc_filesystem,
> +  msaClientID ? "",
> +  jdks ? [jdk jdk8],

Removing `jdk8` works fine for any version newer than Minecraft 1.17. But once you want to play something older, you will need `jdk8`. Same problem other way around
