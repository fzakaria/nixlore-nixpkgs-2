From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildNpmPackage: support makeWrapperArgs
Date: Thu, 05 Oct 2023 23:25:08 +0000
Message-ID: <258384.rc1348099447@nixpkgs.nixlore.dev>
In-Reply-To: <258384.patch.fc96f6d0fdac@nixpkgs.nixlore.dev>
References: <258384@nixpkgs.nixlore.dev> <258384.patch.fc96f6d0fdac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258384#discussion_r1348099447
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -204,10 +208,11 @@ buildNpmPackage rec {
>  * `npmBuildFlags`: Flags to pass to `npm run ${npmBuildScript}`.
>  * `npmPackFlags`: Flags to pass to `npm pack`.
>  * `npmPruneFlags`: Flags to pass to `npm prune`. Defaults to the value of `npmInstallFlags`.
> +* `makeWrapperArgs`: Flags to pass to `makeWrapper`, added to executable calling the generated `.js` with `node` as an interpreter. These scripts are defined in `

```suggestion
* `makeWrapperArgs`: Flags to pass to `makeWrapper`, added to executable calling the generated `.js` with `node` as an interpreter. These scripts are defined in `package.json`.
```

Typo?
