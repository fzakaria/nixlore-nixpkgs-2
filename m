From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mdbook-plantuml: init at 0.7.0
Date: Sat, 13 Nov 2021 12:28:49 +0000
Message-ID: <144594.rc748718970@nixpkgs.nixlore.dev>
In-Reply-To: <144594.patch.fe9be25133d3@nixpkgs.nixlore.dev>
References: <144594@nixpkgs.nixlore.dev> <144594.patch.fe9be25133d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144594#discussion_r748718970
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/mdbook-plantuml/default.nix b/pkgs/tools/text/mdbook-plantuml/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ openssl.dev ]
> +    ++ lib.optionals stdenv.isDarwin [ CoreServices ];
> +
> +  meta = with lib; {
> +    description =
> +      "mdBook preprocessor to render PlantUML diagrams to png images in the book output directory.";

```suggestion
    description = "mdBook preprocessor to render PlantUML diagrams to png images in the book output directory";
```
