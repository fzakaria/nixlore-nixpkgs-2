From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add libraries for codecs of the ogg family to ocamlPackages
Date: Tue, 08 Mar 2022 15:25:37 +0000
Message-ID: <163223.rc821775912@nixpkgs.nixlore.dev>
In-Reply-To: <163223.patch.5dbf73299b51@nixpkgs.nixlore.dev>
References: <163223@nixpkgs.nixlore.dev> <163223.patch.5dbf73299b51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163223#discussion_r821775912
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ogg/default.nix b/pkgs/development/ocaml-modules/ogg/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  buildInputs = [ dune-configurator ];
> +  propagatedBuildInputs = [ libogg ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/savonet/ocaml-ogg";
> +    description = "Bindings to libogg";
> +    license = licenses.gpl2Only;

The license is LGPL 2.1 (https://github.com/savonet/ocaml-ogg/blob/v0.7.0/COPYING). BTW, 0.7.1 is out.
