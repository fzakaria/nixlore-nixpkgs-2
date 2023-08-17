From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/builders/trivial-builders: improvements
Date: Thu, 17 Aug 2023 13:50:31 +0000
Message-ID: <249721.rc1297253752@nixpkgs.nixlore.dev>
In-Reply-To: <249721.patch.32839cca31dc@nixpkgs.nixlore.dev>
References: <249721@nixpkgs.nixlore.dev> <249721.patch.32839cca31dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249721#discussion_r1297253752
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/trivial-builders.chapter.md b/doc/builders/trivial-builders.chapter.md
> @@ -67,99 +101,178 @@ writeTextFile {
> [...]
> +* `name` is the name that Nix will append to the store path in the same way that `stdenv.mkDerivation` uses its `name` attribute.
> +* `paths` is a list of paths to merge.
> +  They can be paths to Nix store derivations or any other subdirectory contained within.
> +* `preferLocalBuild` is an optional boolean flag indicating a preference for the derivation to be built locally instead of with a remote builder.
> +  It is `true` by default.
> +* `allowSubstitutes` is an optional boolean flag indicating if the derivation can be substituted for a remote build.
> +  It is `false` by default.
> +* `postBuild` is an optional script which can be run at the end of building the combined derivation.

```suggestion
* `postBuild` is an optional script which is run at the end of building the combined derivation.
```
