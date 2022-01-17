From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xxh: init at 0.8.8
Date: Mon, 17 Jan 2022 09:59:59 +0000
Message-ID: <147189.rc785804182@nixpkgs.nixlore.dev>
In-Reply-To: <147189.patch.45db27da2ee6@nixpkgs.nixlore.dev>
References: <147189@nixpkgs.nixlore.dev> <147189.patch.45db27da2ee6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147189#discussion_r785804182
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/xxh.nix b/nixos/tests/xxh.nix
> @@ -0,0 +1,67 @@
> [...]
> +        owner = "xxh";
> +        repo = "xxh-shell-zsh";
> +        # gets rarely updated, we can then just replace the hash
> +        rev = "91e1f84f8d6e0852c3235d4813f341230cac439f";
> +        sha256 = "sha256-Y1FrIRxTd0yooK+ZzKcCd6bLSy5E2fRXYAzrIsm7rIc=";
> +      };
> +
> +      patchPhase = ''

```suggestion
      postPatch = ''
```
