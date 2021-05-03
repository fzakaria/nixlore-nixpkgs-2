From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] doc: document nixpkgs-fmt rules
Date: Mon, 03 May 2021 15:24:41 +0000
Message-ID: <121306.rc625165416@nixpkgs.nixlore.dev>
In-Reply-To: <121306.patch.312958240344@nixpkgs.nixlore.dev>
References: <121306@nixpkgs.nixlore.dev> <121306.patch.312958240344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121306#discussion_r625165416
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
> @@ -2,12 +2,59 @@
> [...]
> +The nixpkgs repository is formatted with [nixpkgs-fmt](https://github.com/nix-community/nixpkgs-fmt/).
> +
> +A non-exhaustive list of formatting rules follows. When in doubt, the tool is authoritative.
> +
> +- Use 2 spaces of indentation in Nix expressions, 4 spaces in shell scripts.
>  
> -- Do not use tab characters, i.e. configure your editor to use soft tabs. For instance, use `(setq-default indent-tabs-mode nil)` in Emacs. Everybody has different tab settings so it’s asking for trouble.
> +- Do not use tab characters, i.e. configure your editor to use soft tabs. Everybody has different tab settings so it’s asking for trouble.

```suggestion
- Do not use tab characters, i.e. configure your editor to use soft tabs or replace tabs with two spaces. Please refer to your editors manual on exact details. Everybody has different tab settings so it’s asking for trouble.
```
