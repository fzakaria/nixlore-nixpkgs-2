From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flood: repackage using buildNpmPackage; flood: 4.7.0 -> unstable-2023-06-03
Date: Wed, 26 Jul 2023 21:40:50 +0000
Message-ID: <245435.rc1275509444@nixpkgs.nixlore.dev>
In-Reply-To: <245435.rc1275179163@nixpkgs.nixlore.dev>
References: <245435@nixpkgs.nixlore.dev> <245435.rc1275179163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245435#discussion_r1275509444
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/flood/default.nix b/pkgs/applications/networking/p2p/flood/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, buildNpmPackage, fetchFromGitHub }:
> +
> +buildNpmPackage rec {
> +  pname = "flood";
> +  version = "4.7.0";

~~Well, I tried to build the latest [commit](https://github.com/jesec/flood/commit/2b652f8148dab7134eeeb201b9d81dd6b8bda074), and while it builds successfully I just got a blank screen and some errors in the developer console.~~

~~So I don't know, at least version 4.7.0 seems to works fine.~~

Edit: I think the issue is one of my extensions in Firefox or the fact that I had a previous session. Opening in Chromium or in a private tab in Firefox seems to do the trick.
