From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exa: 0.10.1 -> unstable-2023-03-01
Date: Thu, 29 Jun 2023 12:38:49 +0000
Message-ID: <240490.rc1246564035@nixpkgs.nixlore.dev>
In-Reply-To: <240490.patch.f1ecc7ee4184@nixpkgs.nixlore.dev>
References: <240490@nixpkgs.nixlore.dev> <240490.patch.f1ecc7ee4184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240490#discussion_r1246564035
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/exa/default.nix b/pkgs/tools/misc/exa/default.nix
> @@ -46,13 +39,13 @@ rustPlatform.buildRustPackage rec {
> [...]
> +      --bash completions/bash/exa \
> +      --fish completions/fish/exa.fish \
> +      --zsh completions/zsh/_exa
>    '';
>  
>    # Some tests fail, but Travis ensures a proper build
> -  doCheck = false;
> +  #doCheck = false;

```suggestion
```
