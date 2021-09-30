From: "D4Delta" <D4Delta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.lustre-v6: init at 6.103.3
Date: Thu, 30 Sep 2021 10:31:39 +0000
Message-ID: <139755.rc719275064@nixpkgs.nixlore.dev>
In-Reply-To: <139755.rc719084424@nixpkgs.nixlore.dev>
References: <139755@nixpkgs.nixlore.dev> <139755.rc719084424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139755#discussion_r719275064
X-GitHub-Login: D4Delta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/lutils/default.nix b/pkgs/development/ocaml-modules/lutils/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    url = "http://www-verimag.imag.fr/DIST-TOOLS/SYNCHRONE/pool/lutils.1.51.2.tgz";
> +    sha512 = "f94696be379c62e888410ec3d940c888ca4b607cf59c2e364e93a2a694da65ebe6d531107198b795e80eecc3c6865eedb02659c7e7c4e15c9b28d74aa35d09f8";
> +  };
> +
> +  buildInputs = [
> +    ocaml
> +    findlib
> +    num

Okay, I guess this is because an ocaml program will have to depend on `num` to use `lutils` functions
