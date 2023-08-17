From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/builders/trivial-builders: improvements
Date: Thu, 17 Aug 2023 13:26:17 +0000
Message-ID: <249721.rc1297220617@nixpkgs.nixlore.dev>
In-Reply-To: <249721.patch.32839cca31dc@nixpkgs.nixlore.dev>
References: <249721@nixpkgs.nixlore.dev> <249721.patch.32839cca31dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249721#discussion_r1297220617
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/trivial-builders.chapter.md b/doc/builders/trivial-builders.chapter.md
> @@ -31,34 +46,53 @@ An example of using `runCommand` is provided below.
> [...]
>  :::
> 
> -## `writeTextFile`, `writeText`, `writeTextDir`, `writeScript`, `writeScriptBin` {#trivial-builder-writeText}
> +## `writeTextFile` {#trivial-builder-writeTextFile}
> +
> +There are a range of functions that let you write text files into the Nix store, starting with `writeTextFile`.
> +
> +It accepts one argument as an attribute set containing the following names:

```suggestion
It accepts one argument as an attribute set containing the following attributes:
```
