From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/builders/trivial-builders: improvements
Date: Thu, 17 Aug 2023 13:30:09 +0000
Message-ID: <249721.rc1297225710@nixpkgs.nixlore.dev>
In-Reply-To: <249721.patch.32839cca31dc@nixpkgs.nixlore.dev>
References: <249721@nixpkgs.nixlore.dev> <249721.patch.32839cca31dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249721#discussion_r1297225710
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/trivial-builders.chapter.md b/doc/builders/trivial-builders.chapter.md
> @@ -31,34 +46,53 @@ An example of using `runCommand` is provided below.
> [...]
> +* `name` is the name that Nix will append to the store path in the same way that `stdenv.mkDerivation` uses its `name` attribute.
> +* `text` is the contents of the file to be written.
> +* `executable` is an optional boolean flag indicating if the output file should be executable. It is `false` by default.
> +* `destination` is an optional relative path to be appended to the store path when adding the file to the Nix store.
> +* `checkPhase` is an optional script that can be run to verify the output file. It is empty by default and is typically used to perform syntax checks.
> +* `allowSubstitutes` is an optional boolean flag indicating if the derivation can be substituted for a remote build.
> +  It is `false` by default.
> +* `preferLocalBuild` is an optional boolean flag indicating a preference for the derivation to be built locally instead of with a remote builder.

https://nixos.org/manual/nix/stable/language/advanced-attributes.html?highlight=allowSubstitut#adv-attr-preferLocalBuild
