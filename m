From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add OCaml packages
Date: Mon, 23 Aug 2021 21:14:02 +0000
Message-ID: <134657.rc694313437@nixpkgs.nixlore.dev>
In-Reply-To: <134657.patch.09c67b7232a8@nixpkgs.nixlore.dev>
References: <134657@nixpkgs.nixlore.dev> <134657.patch.09c67b7232a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134657#discussion_r694313437
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/noise/default.nix b/pkgs/development/ocaml-modules/noise/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    callipyge
> +    chacha
> +    digestif
> +    lwt
> +    nocrypto
> +    rfc7748

rfc7748 seems to be a recently introduced dependency which is not necessary for the 0.2.0 release: <https://github.com/emillon/ocaml-noise/blob/v0.2.0/noise.opam>
