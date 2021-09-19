From: "pnmadelaine" <pnmadelaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] camlboot: init unstable-2021-09-08
Date: Sun, 19 Sep 2021 19:13:53 +0000
Message-ID: <138519.rc711789797@nixpkgs.nixlore.dev>
In-Reply-To: <138519.rc711780154@nixpkgs.nixlore.dev>
References: <138519@nixpkgs.nixlore.dev> <138519.rc711780154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138519#discussion_r711789797
X-GitHub-Login: pnmadelaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ocaml/camlboot.nix b/pkgs/development/compilers/ocaml/camlboot.nix
> @@ -0,0 +1,52 @@
> [...]
> +  dontFixup = true;
> +
> +  inherit enableParallelBuilding;
> +
> +  meta = with lib; {
> +    description = "Bootstrap of the OCaml compiler.";
> +    homepage = "https://github.com/Ekdohibs/camlboot";
> +    license = licenses.mit;

What is expected from a maintainer ? (both in terms of work and competence)
