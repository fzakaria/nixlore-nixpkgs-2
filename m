From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.plotkicadsch: init at 0.9
Date: Wed, 31 Aug 2022 20:40:45 +0000
Message-ID: <189045.rc960007201@nixpkgs.nixlore.dev>
In-Reply-To: <189045.rc960005332@nixpkgs.nixlore.dev>
References: <189045@nixpkgs.nixlore.dev> <189045.rc960005332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189045#discussion_r960007201
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/plotkicadsch/default.nix b/pkgs/development/ocaml-modules/plotkicadsch/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  buildInputs = [
> +    base64
> +    cmdliner
> +    # digestif.c is what appears in the dune file
> +    digestif
> +    git-unix
> +    kicadsch
> +    # lwt.unix

Sorry about that, fixed.
