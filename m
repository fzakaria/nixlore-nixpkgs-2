From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opam2json: init at v0.2
Date: Sat, 16 Jul 2022 19:29:07 +0000
Message-ID: <181758.rc922713193@nixpkgs.nixlore.dev>
In-Reply-To: <181758.patch.fcd75613ea1f@nixpkgs.nixlore.dev>
References: <181758@nixpkgs.nixlore.dev> <181758.patch.fcd75613ea1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181758#discussion_r922713193
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/opam2json/default.nix b/pkgs/development/tools/ocaml/opam2json/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  };
> +
> +  buildInputs = [ yojson opam-file-format cmdliner ];
> +  nativeBuildInputs = [ ocaml findlib opam-installer ];
> +
> +  preInstall = ''export PREFIX="$out"'';
> +
> +  meta = with lib; {

What about license and homepage?
