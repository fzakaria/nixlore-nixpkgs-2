From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dhallPackages.buildDhallUrl: add function for easily building dhall remote imports
Date: Fri, 29 Oct 2021 13:14:20 +0000
Message-ID: <142825.rc739222473@nixpkgs.nixlore.dev>
In-Reply-To: <142825.patch.2e1d84e9fb53@nixpkgs.nixlore.dev>
References: <142825@nixpkgs.nixlore.dev> <142825.patch.2e1d84e9fb53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142825#discussion_r739222473
X-GitHub-Login: SuperSandro2000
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

One final new line to much
