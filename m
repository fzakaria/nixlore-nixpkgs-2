From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fonttools: 4.21.1 -> 4.26.2; psautohint: 2.3.0 -> 2.3.1; afdko: 3.5.1 -> 3.7.1; nototools: 0.2.13 -> 0.2.16
Date: Thu, 28 Oct 2021 16:40:26 +0000
Message-ID: <140650.rc738571281@nixpkgs.nixlore.dev>
In-Reply-To: <140650.rc722512316@nixpkgs.nixlore.dev>
References: <140650@nixpkgs.nixlore.dev> <140650.rc722512316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140650#discussion_r738571281
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/antlr/4.9.nix b/pkgs/development/tools/parsing/antlr/4.9.nix
> @@ -0,0 +1,95 @@
> +{ lib, stdenv, fetchurl, jre
> +, fetchpatch, fetchFromGitHub, cmake, ninja, pkg-config, libuuid, utf8cpp, darwin }:

I think the reasoning behind it is that darwin is a bit similar to pkgs which we also don't input in a whole even if not overrides or splicing is used. I think it can be seen as preparation if it is ever done.
