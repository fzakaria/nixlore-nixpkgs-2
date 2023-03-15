From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] lisp-modules: replace with an implementation based on github:uthar/nix-cl
Date: Wed, 15 Mar 2023 18:07:25 +0000
Message-ID: <218870.rc1137553342@nixpkgs.nixlore.dev>
In-Reply-To: <218870.rc1136669126@nixpkgs.nixlore.dev>
References: <218870@nixpkgs.nixlore.dev> <218870.rc1136669126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218870#discussion_r1137553342
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules/nix-cl.nix b/pkgs/development/lisp-modules/nix-cl.nix
> @@ -0,0 +1,311 @@
> [...]
> +          --prefix PATH : "${makeBinPath (o.propagatedBuildInputs or [])}"
> +      '';
> +    });
> +
> +  wrapLisp = {
> +    pkg
> +    , faslExt
> +    , program ? pkg.pname

thanks, fixed
