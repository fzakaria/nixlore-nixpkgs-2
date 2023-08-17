From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/builders/trivial-builders: improvements
Date: Thu, 17 Aug 2023 13:54:36 +0000
Message-ID: <249721.rc1297259775@nixpkgs.nixlore.dev>
In-Reply-To: <249721.patch.32839cca31dc@nixpkgs.nixlore.dev>
References: <249721@nixpkgs.nixlore.dev> <249721.patch.32839cca31dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249721#discussion_r1297259775
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/trivial-builders.chapter.md b/doc/builders/trivial-builders.chapter.md
> @@ -197,27 +309,24 @@ produces an output path `/nix/store/<hash>-runtime-deps` containing
> [...]
> +and the other paths that are indirectly required to run `hello`.
>  
>  ## `writeDirectReferencesToFile` {#trivial-builder-writeDirectReferencesToFile}
>  
> -Writes the set of references to the output file, that is, their immediate dependencies.
> -
> -This produces the equivalent of `nix-store -q --references`.
> +Writes the set of immediate references for a given derivation to a file.

Direct dependencies of a derivation output.
