From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add OCaml packages
Date: Thu, 19 Aug 2021 14:25:05 +0000
Message-ID: <134657.rc692161390@nixpkgs.nixlore.dev>
In-Reply-To: <134657.patch.3d3d421f5889@nixpkgs.nixlore.dev>
References: <134657@nixpkgs.nixlore.dev> <134657.patch.3d3d421f5889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134657#discussion_r692161390
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/chacha/default.nix b/pkgs/development/ocaml-modules/chacha/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  doCheck = lib.versionAtLeast ocaml.version "4.05";
> +  checkInputs = [ alcotest ];
> +
> +  meta = {
> +    homepage = "https://github.com/abeaumont/ocaml-chacha";
> +    description = "ChaCha20, ChaCha12 and ChaCha8 encryption functions, in OCaml";
> +    longDescription = ''
> +        An OCaml implementation of ChaCha functions, both ChaCha20 and the reduced

Indentation fail?
