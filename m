From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Thu, 06 Oct 2022 08:54:41 +0000
Message-ID: <189539.rc988740793@nixpkgs.nixlore.dev>
In-Reply-To: <189539.patch.c95adb6a5b38@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.patch.c95adb6a5b38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r988740793
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -275,6 +275,51 @@ mkYarnPackage rec {
> [...]
> +}
> +```
> +
> +#### Arguments {#javascript-buildNpmPackage-arguments}
> +
> +* `npmDepsHash`: The output hash of the dependencies for this project. Can be calculated in advance with `prefetch-npm-deps`.
> +* `makeCacheWritable`: Whether to make the cache writable prior to installing dependencies. Don't set this unless npm tries to write to the cache directory, as it can slow down the build.
> +* `npmBuildScript`: The script to run to build the project. Defaults to `build`.

```suggestion
* `npmBuildScript`: The script to run to build the project. Defaults to `"build"`.
```
