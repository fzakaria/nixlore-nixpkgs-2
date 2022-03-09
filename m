From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add libraries for codecs of the ogg family to ocamlPackages
Date: Wed, 09 Mar 2022 06:30:18 +0000
Message-ID: <163223.rc822324829@nixpkgs.nixlore.dev>
In-Reply-To: <163223.patch.ed68ae370897@nixpkgs.nixlore.dev>
References: <163223@nixpkgs.nixlore.dev> <163223.patch.ed68ae370897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163223#discussion_r822324829
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/flac/default.nix b/pkgs/development/ocaml-modules/flac/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ dune-configurator ];
> +  propagatedBuildInputs = [ ogg flac.dev ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/savonet/ocaml-alsa";
> +    description = "OCaml interface for libasound2";

These fields do not seem to be correct.
