From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dhallPackages.buildDhallUrl: add function for easily building dhall remote imports
Date: Mon, 08 Nov 2021 00:22:06 +0000
Message-ID: <142825.rc744341096@nixpkgs.nixlore.dev>
In-Reply-To: <142825.rc739227528@nixpkgs.nixlore.dev>
References: <142825@nixpkgs.nixlore.dev> <142825.rc739227528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142825#discussion_r744341096
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/dhall.section.md b/doc/languages-frameworks/dhall.section.md
> @@ -342,6 +342,37 @@ $ dhall-to-nixpkgs directory ~/proj/dhall-semver
> [...]
> +This can be used like the following:
> +
> +```bash
> +$ dhall-to-nixpkgs directory --fixed-output-derivations ~/proj/dhall-semver
> +{ buildDhallDirectoryPackage, buildDhallUrl }:
> +  buildDhallDirectoryPackage {
> +    name = "proj";
> +    src = /Users/gabriel/proj/dhall-semver;

Yeah, I introduced that by mistake when I authored the documentation.  Feel free to replace it with a more generic filepath (e.g. `~/proj/dhall-semver`)
