From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-manual-mmdoc, nixos-manual-mmdoc: init
Date: Tue, 16 Nov 2021 14:43:29 +0000
Message-ID: <108063.rc750343433@nixpkgs.nixlore.dev>
In-Reply-To: <108063@nixpkgs.nixlore.dev>
References: <108063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108063#discussion_r750343433
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixdoc/nixdoc-commonmark.nix b/pkgs/tools/nix/nixdoc/nixdoc-commonmark.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "nix-community";
> +    repo = "nixdoc";
> +    rev = "453159e97d12849da83ce8d4d385067983f8c5cc";
> +    hash = "sha256-m+Du8n3kDoez7xbTV6FGF+bgJ2tSTGg2DclYKlAyGxA=";
> +  };
> +
> +  buildInputs = lib.optional stdenv.isDarwin [ darwin.Security ];

```suggestion
  buildInputs = lib.optional stdenv.isDarwin [ Security ];
```
