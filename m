From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv/stdenv.chapter.md: add information about nix-update-script and nixpkgs-update
Date: Mon, 14 Aug 2023 15:15:20 +0000
Message-ID: <249105.rc1293612522@nixpkgs.nixlore.dev>
In-Reply-To: <249105.patch.ae8aba383699@nixpkgs.nixlore.dev>
References: <249105@nixpkgs.nixlore.dev> <249105.patch.ae8aba383699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249105#discussion_r1293612522
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -425,6 +425,16 @@ A script to be run by `maintainers/scripts/update.nix` when the package is match
>    };
>    ```
>  
> +::: {.tip}
> +A common pattern is to use the [`nix-update-script`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/common-updater/nix-update.nix) attribute provided in Nixpkgs, which runs [`nix-update`](https://github.com/Mic92/nix-update):
> +
> +```nix
> +passhtru.updateScript = nix-update-script { };

```suggestion
passthru.updateScript = nix-update-script { };
```
