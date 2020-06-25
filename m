From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dune-release: init at 1.3.3
Date: Thu, 25 Jun 2020 20:34:49 +0000
Message-ID: <91485.rc445822334@nixpkgs.nixlore.dev>
In-Reply-To: <91485.patch.e35f9f596237@nixpkgs.nixlore.dev>
References: <91485@nixpkgs.nixlore.dev> <91485.patch.e35f9f596237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91485#discussion_r445822334
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/opam-format/default.nix b/pkgs/development/ocaml-modules/opam-format/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  # opam-format does not call curl at run time
> +  configureFlags = [ "--disable-checks" ];
> +
> +  nativeBuildInputs = [ unzip ];
> +  propagatedBuildInputs = [ opam-core opam-file-format ];
> +
> +  meta = with lib; {
> +    inherit (opam-core.meta) homepage;

License?
