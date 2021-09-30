From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bump ocaml lsp 1.8.3
Date: Thu, 30 Sep 2021 06:41:07 +0000
Message-ID: <139929.rc719102264@nixpkgs.nixlore.dev>
In-Reply-To: <139929.rc718654293@nixpkgs.nixlore.dev>
References: <139929@nixpkgs.nixlore.dev> <139929.rc718654293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139929#discussion_r719102264
X-GitHub-Login: Zimmi48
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

OK thanks for the explanations!
