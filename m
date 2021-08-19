From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add OCaml packages
Date: Thu, 19 Aug 2021 14:28:11 +0000
Message-ID: <134657.rc692164397@nixpkgs.nixlore.dev>
In-Reply-To: <134657.r734057785@nixpkgs.nixlore.dev>
References: <134657@nixpkgs.nixlore.dev> <134657.r734057785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134657#discussion_r692164397
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/tweetnacl/default.nix b/pkgs/development/ocaml-modules/tweetnacl/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    repo = "ocaml-tweetnacl";
> +    rev = "79b1fa0b2d4c0723acb0778b2259f9d69b6ed5dc";
> +    sha256 = "sha256-CobchNy45Yz/bsLpeRxd1chy+YI+/9yUf31An6bkmL0=";
> +  };
> +
> +  patches = [
> +    # replaces jbuild with dune
> +    ./0001-upgrade-build-tool.patch

I would rather `fetchpatch` <https://github.com/vbmithr/ocaml-tweetnacl//commit/aa77257d1c0f29b08f0b8a3bc8741661dcff50a7.patch> which github will keep around.
