From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.treeo: 0.4.0 -> 0.0.9
Date: Mon, 14 Feb 2022 04:21:10 +0000
Message-ID: <159933.rc805494847@nixpkgs.nixlore.dev>
In-Reply-To: <159933.patch.61a3b62d6cec@nixpkgs.nixlore.dev>
References: <159933@nixpkgs.nixlore.dev> <159933.patch.61a3b62d6cec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159933#discussion_r805494847
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/treeo/default.nix b/pkgs/development/python-modules/treeo/default.nix
> @@ -4,41 +4,41 @@
> [...]
>    nativeBuildInputs = [
>      poetry-core
>    ];
>  
>    # jax is not declared in the dependencies, but is necessary.
>    propagatedBuildInputs = [
>      jax
> +    jaxlib

Thank you! This should not have been in `propagatedBuildInputs` to begin with per https://nixos.wiki/wiki/JAX#How_do_I_package_JAX_libraries.3F.
