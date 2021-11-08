From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dhallPackages.buildDhallUrl: add function for easily building dhall remote imports
Date: Mon, 08 Nov 2021 04:19:06 +0000
Message-ID: <142825.rc744396556@nixpkgs.nixlore.dev>
In-Reply-To: <142825.rc739225930@nixpkgs.nixlore.dev>
References: <142825@nixpkgs.nixlore.dev> <142825.rc739225930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142825#discussion_r744396556
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/dhall.section.md b/doc/languages-frameworks/dhall.section.md
> @@ -342,6 +342,37 @@ $ dhall-to-nixpkgs directory ~/proj/dhall-semver
> [...]
> +
> +`dhall-to-nixpkgs` has the ability to fetch and build remote imports as
> +fixed-output derivations by using their Dhall integrity check.  This is
> +sometimes easier than manually packaging all remote imports.
> +
> +This can be used like the following:
> +
> +```bash

I fixed this in 048939c593c.
