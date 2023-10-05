From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildNpmPackage: support makeWrapperArgs
Date: Thu, 05 Oct 2023 23:26:47 +0000
Message-ID: <258384.rc1348100293@nixpkgs.nixlore.dev>
In-Reply-To: <258384.patch.fc96f6d0fdac@nixpkgs.nixlore.dev>
References: <258384@nixpkgs.nixlore.dev> <258384.patch.fc96f6d0fdac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258384#discussion_r1348100293
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -217,6 +222,15 @@ $ prefetch-npm-deps package-lock.json
> [...]
> +#### fetchNpmDeps {#javascript-buildNpmPackage-fetchNpmDeps}
> +
> +`fetchNpmDeps` is a Nix function that requires the following mandatory arguments:
> +
> +- `src`: A directory / tarball with `package-lock.json` file
> +- `hash`: The output hash of the node dependencies defined in `package-lock.json`.
> +
> +And it returns a derivation with all `package-lock.json` dependencies downloaded into `$out/`, useable as a NodeJS cache, when you need to access it manually.

```suggestion
It returns a derivation with all `package-lock.json` dependencies downloaded into `$out/`, usable as an npm cache.
```

Tiny voice nit (feel free to ignore that one, I don't feel that strongly) and clarifying it's an npm cache, not a generalized Node.js cache
