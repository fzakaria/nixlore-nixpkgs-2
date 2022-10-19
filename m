From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.tezos-bls12-381-polynomial: init at 0.1.2
Date: Wed, 19 Oct 2022 15:30:48 +0000
Message-ID: <196583.rc999625056@nixpkgs.nixlore.dev>
In-Reply-To: <196583.patch.f033d6130336@nixpkgs.nixlore.dev>
References: <196583@nixpkgs.nixlore.dev> <196583.patch.f033d6130336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196583#discussion_r999625056
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/tezos-bls12-381-polynomial/plompiler.nix b/pkgs/development/ocaml-modules/tezos-bls12-381-polynomial/plompiler.nix
> @@ -0,0 +1,41 @@
> [...]
> +  inherit (tezos-bls12-381-polynomial) version src;
> +
> +  propagatedBuildInputs = [
> +    hacl-star
> +    bls12-381
> +    tezos-bls12-381-polynomial
> +    data-encoding
> +    data-encoding

This looks redundant.
