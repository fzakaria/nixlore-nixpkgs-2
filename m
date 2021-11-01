From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dhallPackages.buildDhallUrl: add function for easily building dhall remote imports
Date: Mon, 01 Nov 2021 05:05:24 +0000
Message-ID: <142825.rc739959026@nixpkgs.nixlore.dev>
In-Reply-To: <142825.rc739227528@nixpkgs.nixlore.dev>
References: <142825@nixpkgs.nixlore.dev> <142825.rc739227528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142825#discussion_r739959026
X-GitHub-Login: cdepillabout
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

This is just an example, so I imagine it is fine as-is.  I was mostly just copying from a similar example earlier in this file.
