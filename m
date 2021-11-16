From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-manual-mmdoc, nixos-manual-mmdoc: init
Date: Tue, 16 Nov 2021 14:43:49 +0000
Message-ID: <108063.rc750343817@nixpkgs.nixlore.dev>
In-Reply-To: <108063@nixpkgs.nixlore.dev>
References: <108063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108063#discussion_r750343817
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/mmdoc/default.nix b/pkgs/tools/text/mmdoc/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    repo = "mmdoc";
> +    rev = version;
> +    hash = "sha256-MZdLEdcNLUYWWyHb3qjNyi7MUwiqm3dNLHIb+VKqUcQ=";
> +  };
> +
> +  nativeBuildInputs = [ ninja meson pkg-config ];
> +
> +  buildInputs = [ cmark-gfm fastJson xxd libzip.dev ];

```suggestion
  buildInputs = [ cmark-gfm fastJson xxd libzip ];
```

should be choosen automatically.
