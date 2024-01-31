From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foonathan-memory: init at 0.7-3
Date: Wed, 31 Jan 2024 18:29:49 +0000
Message-ID: <254526.rc1473286561@nixpkgs.nixlore.dev>
In-Reply-To: <254526.patch.c5b2dd9e8d2e@nixpkgs.nixlore.dev>
References: <254526@nixpkgs.nixlore.dev> <254526.patch.c5b2dd9e8d2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254526#discussion_r1473286561
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foonathan-memory/package.nix b/pkgs/by-name/fo/foonathan-memory/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +, cmake
> +, doctest
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "foonathan-memory";
> +  version = "0.7-3";
> +

```suggestion

  outputs = [ "out" "dev" ];

```
