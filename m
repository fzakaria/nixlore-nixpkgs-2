From: "rgrinberg" <rgrinberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bump ocaml lsp 1.8.3
Date: Wed, 29 Sep 2021 15:46:05 +0000
Message-ID: <139929.rc718654293@nixpkgs.nixlore.dev>
In-Reply-To: <139929.patch.4d1930a99c70@nixpkgs.nixlore.dev>
References: <139929@nixpkgs.nixlore.dev> <139929.patch.4d1930a99c70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139929#discussion_r718654293
X-GitHub-Login: rgrinberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocamlformat-rpc-lib/default.nix b/pkgs/development/ocaml-modules/ocamlformat-rpc-lib/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  propagatedBuildInputs = [ csexp sexplib0 ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/ocaml-ppx/ocamlformat";
> +    description = "Auto-formatter for OCaml code (RPC mode)";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ Zimmi48 marsam ];

I used the same maintainers as for the ocamlformat tool itself. Hopefully @marsam and @Zimmi48 don't mind.
