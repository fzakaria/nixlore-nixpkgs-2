From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mdbook-graphviz: init at 0.1.2
Date: Tue, 12 Oct 2021 19:02:03 +0000
Message-ID: <141395.rc727412940@nixpkgs.nixlore.dev>
In-Reply-To: <141395.patch.56e72ab78a0d@nixpkgs.nixlore.dev>
References: <141395@nixpkgs.nixlore.dev> <141395.patch.56e72ab78a0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141395#discussion_r727412940
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/mdbook-graphviz/default.nix b/pkgs/tools/text/mdbook-graphviz/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [ CoreServices ];
> +
> +  checkInputs = [ graphviz ];
> +
> +  meta = with lib; {
> +    description = "A preprocessor for mdbook, rendering Graphviz graphs to HTML at build time.";
> +    homepage = "https://github.com/dylanowen/${pname}";

```suggestion
    homepage = "https://github.com/dylanowen/mdbook-graphviz";
```
