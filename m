From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.bls12-381-signature: init at 1.0.0
Date: Mon, 24 Oct 2022 08:13:15 +0000
Message-ID: <197494.rc1003005293@nixpkgs.nixlore.dev>
In-Reply-To: <197494.patch.87696033334c@nixpkgs.nixlore.dev>
References: <197494@nixpkgs.nixlore.dev> <197494.patch.87696033334c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197494#discussion_r1003005293
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/bls12-381-signature/default.nix b/pkgs/development/ocaml-modules/bls12-381-signature/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  integers_stubs_js,
> +}:
> +
> +buildDunePackage rec {
> +  pname = "bls12-381-signature";
> +  version = "1.0.0";
> +  src = fetchzip {
> +    url = "https://gitlab.com/nomadic-labs/cryptography/ocaml-${pname}/-/archive/${version}/ocaml-bls12-381-signature-$¥{version}.tar.bz2";

This is unusual: `$¥{`. What is it?
