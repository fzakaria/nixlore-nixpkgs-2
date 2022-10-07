From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Fri, 07 Oct 2022 08:50:22 +0000
Message-ID: <189539.rc989852233@nixpkgs.nixlore.dev>
In-Reply-To: <189539.rc988730392@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.rc988730392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r989852233
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -275,6 +275,51 @@ mkYarnPackage rec {
> [...]
> +
> +* `npmDepsHash`: The output hash of the dependencies for this project. Can be calculated in advance with `prefetch-npm-deps`.
> +* `makeCacheWritable`: Whether to make the cache writable prior to installing dependencies. Don't set this unless npm tries to write to the cache directory, as it can slow down the build.
> +* `npmBuildScript`: The script to run to build the project. Defaults to `build`.
> +* `npmFlagsArray`: Flags to pass to all npm commands.
> +* `npmInstallFlagsArray`: Flags to pass to `npm ci`.
> +* `npmBuildFlagsArray`: Flags to pass to `npm run ${npmBuildScript}`.
> +* `npmPackFlagsArray`: Flags to pass to `npm pack`.

> What is that? Does that use headers instead of bullets for the list items or something?

https://www.markdownguide.org/extended-syntax/#definition-lists

https://developer.mozilla.org/en-US/docs/Web/HTML/Element/dl

> Also: how do you feel about warning if a non-array is passed? I think that would also be good for UX.

@infinisil can answer this better or refer this to someone adequately qualified. I try to focus only on documentation to get anything done at all.
