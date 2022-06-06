From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.mm: init at 0.8.1
Date: Mon, 06 Jun 2022 07:33:23 +0000
Message-ID: <176486.rc889895539@nixpkgs.nixlore.dev>
In-Reply-To: <176486.patch.aa0291b690f1@nixpkgs.nixlore.dev>
References: <176486@nixpkgs.nixlore.dev> <176486.patch.aa0291b690f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176486#discussion_r889895539
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mm/default.nix b/pkgs/development/ocaml-modules/mm/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    owner = "savonet";
> +    repo = "ocaml-mm";
> +    rev = "v${version}";
> +    sha256 = "sha256-7ozt+OgKNxMnjl2R+/ce27ZyL+T6BShvnnFE5BasJC4=";
> +  };
> +
> +  buildInputs = [ dune-configurator ];
> +  propagatedBuildInputs = [ alsa ao mad pulseaudio theora ]; # ocamlsdl is blocked in nixpkgs from building for ocaml >= 4.06

I don’t understand the comment. What does it mean?
