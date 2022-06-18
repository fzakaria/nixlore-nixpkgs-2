From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Sat, 18 Jun 2022 20:21:22 +0000
Message-ID: <158486.rc901012415@nixpkgs.nixlore.dev>
In-Reply-To: <158486@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#discussion_r901012415
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -21,6 +21,20 @@ In addition to numerous new and upgraded packages, this release has the followin
> [...]
> +
> +  The package attribute `singularity` is specified as `singularity-legacy`.
> +
> +  The packages are now build with `buildGoModule` instead of `buildGoPackage`.
> +  Building from unvendored sources is now supported through `override`,
> +  while attribute `goPackagePath` is no longer provided.
> +
> +  `programs.singularity` remains the same name, while adding the option `package` to specify which package to use.

```suggestion
  `programs.singularity` got a new `package` option to specify which package to use.
```
