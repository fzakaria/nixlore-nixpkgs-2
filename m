From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] concatTextFile: init
Date: Thu, 02 Dec 2021 10:01:30 +0000
Message-ID: <147690.rc760935127@nixpkgs.nixlore.dev>
In-Reply-To: <147690.patch.6f0eae6d37f3@nixpkgs.nixlore.dev>
References: <147690@nixpkgs.nixlore.dev> <147690.patch.6f0eae6d37f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147690#discussion_r760935127
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/trivial-builders.chapter.md b/doc/builders/trivial-builders.chapter.md
> @@ -47,6 +47,12 @@ These functions write `text` to the Nix store. This is useful for creating scrip
>  
>  Many more commands wrap `writeTextFile` including `writeText`, `writeTextDir`, `writeScript`, and `writeScriptBin`. These are convenience functions over `writeTextFile`.
>  
> +## `concatTextFile`, `concatText`, `concatScript` {#trivial-builder-concatText}
> +
> +These functions concatenate `files` to the Nix store in a single file. This is useful for configuration files structured in lines of text. `concatTextFile` takes an attribute set and expects two arguments, `name` and `files`. `name` corresponds to the name used in the Nix store path. `files` will be the files to be concatenated. You can also set `executable` to true to make this file have the executable bit set.
> +
> +Many more commands wrap `concatTextFile` including `concatText` and`concatScript`, . These are convenience functions over `concatTextFile`.

```suggestion
`concatText` and`concatScript` wrap `concatTextFile` for convenience.
```
