From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.secp256k1-internal: init at 0.2.0
Date: Fri, 16 Jul 2021 06:11:25 +0000
Message-ID: <130278.rc670990745@nixpkgs.nixlore.dev>
In-Reply-To: <130278.rc670669311@nixpkgs.nixlore.dev>
References: <130278@nixpkgs.nixlore.dev> <130278.rc670669311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130278#discussion_r670990745
X-GitHub-Login: ulrikstrid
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

Thank you, moved it to `buildInputs` since it won't build without it
