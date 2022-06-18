From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Sat, 18 Jun 2022 20:21:09 +0000
Message-ID: <158486.rc901012389@nixpkgs.nixlore.dev>
In-Reply-To: <158486@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#discussion_r901012389
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -21,6 +21,20 @@ In addition to numerous new and upgraded packages, this release has the followin
> [...]
> +  * `singularity-ce`: From `sylabs/singularity`, which is the fork by Sylabs Inc.. The import path is `github.com/sylabs/singularity`
> +
> +  The package attribute `singularity` is specified as `singularity-legacy`.
> +
> +  The packages are now build with `buildGoModule` instead of `buildGoPackage`.
> +  Building from unvendored sources is now supported through `override`,
> +  while attribute `goPackagePath` is no longer provided.
> +

```suggestion
```
We don't need really need this and the changelog is usually long enough already.
