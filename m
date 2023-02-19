From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Replace lisp-modules with implementation based on github:uthar/nix-cl
Date: Sun, 19 Feb 2023 14:47:30 +0000
Message-ID: <216051.rc1111251593@nixpkgs.nixlore.dev>
In-Reply-To: <216051.patch.005a65ded9f1@nixpkgs.nixlore.dev>
References: <216051@nixpkgs.nixlore.dev> <216051.patch.005a65ded9f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216051#discussion_r1111251593
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules/setup-hook.nix b/pkgs/development/lisp-modules/setup-hook.nix
> @@ -0,0 +1,14 @@
> [...]
> +# in runCommand "asdf-setup-hook.sh" {
> +  # inherit dependencies;
> +  # inherit (builtins) storeDir;
> +# } ''
> +  # cp ${hook} hook.sh
> +  # substituteAllInPlace hook.sh
> +  # mv hook.sh $out
> +# ''

This looks incomplete to me
