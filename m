From: "Minion3665" <Minion3665@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] polymc,prismlauncher: replace PolyMC with PrismLauncher
Date: Tue, 18 Oct 2022 18:56:03 +0000
Message-ID: <196624.rc998601244@nixpkgs.nixlore.dev>
In-Reply-To: <196624.rc998595217@nixpkgs.nixlore.dev>
References: <196624@nixpkgs.nixlore.dev> <196624.rc998595217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196624#discussion_r998601244
X-GitHub-Login: Minion3665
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

~~We likely don't need both jdks, this was based on the PolyMC derivation which had both jdks. I'm going to try removing one and checking if it still works fine~~

Based on LunNova's comments, I'm not going to do that.
