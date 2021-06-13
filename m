From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-manual-mmdoc, nixos-manual-mmdoc: init
Date: Sun, 13 Jun 2021 17:48:11 +0000
Message-ID: <108063.rc650556728@nixpkgs.nixlore.dev>
In-Reply-To: <108063@nixpkgs.nixlore.dev>
References: <108063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108063#discussion_r650556728
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixdoc/nixdoc-commonmark.nix b/pkgs/tools/nix/nixdoc/nixdoc-commonmark.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "nix-community";
> +    repo  = "nixdoc";
> +    rev = "f05e23d40799f4dbaee92066e5be1f77ea463129";
> +    hash = "sha256-kG/pIhqIQYuPfKG5LXOTKjNVpNldvpoL0/6jptodn4U=";
> +  };
> +
> +  buildInputs =  lib.optional stdenv.isDarwin [ darwin.Security ];

```suggestion
  buildInputs = lib.optional stdenv.isDarwin [ darwin.Security ];
```
