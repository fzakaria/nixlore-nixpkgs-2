From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.secp256k1-internal: init at 0.2.0
Date: Thu, 15 Jul 2021 17:24:56 +0000
Message-ID: <130278.rc670669311@nixpkgs.nixlore.dev>
In-Reply-To: <130278.patch.276c4d0a2906@nixpkgs.nixlore.dev>
References: <130278@nixpkgs.nixlore.dev> <130278.patch.276c4d0a2906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130278#discussion_r670669311
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/secp256k1-internal/default.nix b/pkgs/development/ocaml-modules/secp256k1-internal/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  useDune2 = true;
> +
> +  propagatedBuildInputs = [
> +    gmp
> +    cstruct
> +    bigstring
> +    dune-configurator

I guess that `dune-configurator` need not be propagated.
