From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dhallPackages.buildDhallUrl: add function for easily building dhall remote imports
Date: Mon, 01 Nov 2021 04:42:57 +0000
Message-ID: <142825.rc739953340@nixpkgs.nixlore.dev>
In-Reply-To: <142825.rc739222473@nixpkgs.nixlore.dev>
References: <142825@nixpkgs.nixlore.dev> <142825.rc739222473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142825#discussion_r739953340
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/dhall/default.nix b/pkgs/test/dhall/default.nix
> @@ -0,0 +1,6 @@
> +{ lib, callPackage }:
> +
> +lib.recurseIntoAttrs {
> +  buildDhallUrl = callPackage ./buildDhallUrl { };
> +}
> +

Good catch.

```suggestion
```
