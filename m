From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fonttools: 4.21.1 -> 4.26.2; psautohint: 2.3.0 -> 2.3.1; afdko: 3.5.1 -> 3.7.1; nototools: 0.2.13 -> 0.2.16
Date: Thu, 07 Oct 2021 22:27:19 +0000
Message-ID: <140650.rc724576181@nixpkgs.nixlore.dev>
In-Reply-To: <140650.rc722512316@nixpkgs.nixlore.dev>
References: <140650@nixpkgs.nixlore.dev> <140650.rc722512316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140650#discussion_r724576181
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/antlr/4.9.nix b/pkgs/development/tools/parsing/antlr/4.9.nix
> @@ -0,0 +1,95 @@
> +{ lib, stdenv, fetchurl, jre
> +, fetchpatch, fetchFromGitHub, cmake, ninja, pkg-config, libuuid, utf8cpp, darwin }:

Hmm, what advantage does that have? I don't think you'd ever be overriding frameworks individually and splicing doesn't work in both situations.
