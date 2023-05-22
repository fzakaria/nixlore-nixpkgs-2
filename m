From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: document dontNpmBuild option
Date: Mon, 22 May 2023 00:28:50 +0000
Message-ID: <230157.rc1199855269@nixpkgs.nixlore.dev>
In-Reply-To: <230157.rc1199667732@nixpkgs.nixlore.dev>
References: <230157@nixpkgs.nixlore.dev> <230157.rc1199667732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230157#discussion_r1199855269
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -196,6 +196,7 @@ buildNpmPackage rec {
>  * `npmDepsHash`: The output hash of the dependencies for this project. Can be calculated in advance with [`prefetch-npm-deps`](#javascript-buildNpmPackage-prefetch-npm-deps).
>  * `makeCacheWritable`: Whether to make the cache writable prior to installing dependencies. Don't set this unless npm tries to write to the cache directory, as it can slow down the build.
>  * `npmBuildScript`: The script to run to build the project. Defaults to `"build"`.
> +* `dontNpmBuild`: Option to disable running the build script, set to `true` if it's missing in the project. Defaults to `false`.

That's not a bad idea. I'm not sure how best to phrase or whether it should even go here or somewhere else in the docs, though

We are also missing docs for `dontNpmInstall`
