From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Thu, 06 Oct 2022 14:36:05 +0000
Message-ID: <189539.rc989132392@nixpkgs.nixlore.dev>
In-Reply-To: <189539.rc988730392@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.rc988730392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r989132392
X-GitHub-Login: winterqt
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

> I wanted to ask you to use a definition list instead of a list.

What is that? Does that use headers instead of bullets for the list items or something?
