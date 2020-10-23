From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nimlsp: init at 0.2.4
Date: Fri, 23 Oct 2020 08:55:56 +0000
Message-ID: <99474.rc510737211@nixpkgs.nixlore.dev>
In-Reply-To: <99474.rc510711443@nixpkgs.nixlore.dev>
References: <99474@nixpkgs.nixlore.dev> <99474.rc510711443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99474#discussion_r510737211
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/nimlsp/default.nix b/pkgs/development/tools/misc/nimlsp/default.nix
> @@ -0,0 +1,58 @@
> +{ stdenv, fetchFromGitHub, nim, termbox, pcre }:
> +
> +let
> +  astpatternmatching = fetchFromGitHub {

This is awkward but fine until we get something like what is done for Go and Rust.
