From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init shine, and ocamlPackages.shine
Date: Wed, 09 Mar 2022 19:50:17 +0000
Message-ID: <163225.rc823023984@nixpkgs.nixlore.dev>
In-Reply-To: <163225.patch.a6d58e04eaab@nixpkgs.nixlore.dev>
References: <163225@nixpkgs.nixlore.dev> <163225.patch.a6d58e04eaab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163225#discussion_r823023984
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/shine/default.nix b/pkgs/development/ocaml-modules/shine/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  };
> +
> +  buildInputs = [ dune-configurator ];
> +  propagatedBuildInputs = [ shine ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/savonet/ocaml-shine";
> +    description = "binding to the fixed-point mp3 encoding library shine. ";

Please double check the relevant part of the manual: https://nixos.org/manual/nixpkgs/stable/#var-meta-description
