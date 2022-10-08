From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Sat, 08 Oct 2022 00:49:51 +0000
Message-ID: <189539.rc990564440@nixpkgs.nixlore.dev>
In-Reply-To: <189539.rc988727459@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.rc988727459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r990564440
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -275,6 +275,51 @@ mkYarnPackage rec {
> [...]
> +  };
> +}
> +```
> +
> +#### Arguments {#javascript-buildNpmPackage-arguments}
> +
> +* `npmDepsHash`: The output hash of the dependencies for this project. Can be calculated in advance with `prefetch-npm-deps`.
> +* `makeCacheWritable`: Whether to make the cache writable prior to installing dependencies. Don't set this unless npm tries to write to the cache directory, as it can slow down the build.

Why drop "whether to"?
