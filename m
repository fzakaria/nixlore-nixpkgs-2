From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update socket2 in (some) packages for Rust 1.64 compatibility
Date: Fri, 07 Oct 2022 15:43:26 +0000
Message-ID: <194845.rc990225520@nixpkgs.nixlore.dev>
In-Reply-To: <194845.patch.052dca32e2cb@nixpkgs.nixlore.dev>
References: <194845@nixpkgs.nixlore.dev> <194845.patch.052dca32e2cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194845#discussion_r990225520
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mozwire/default.nix b/pkgs/tools/networking/mozwire/default.nix
> @@ -1,19 +1,25 @@
> -{ rustPlatform, lib, stdenv, fetchFromGitHub, Security }:
> +{ rustPlatform
> +, lib
> +, stdenv
> +, fetchFromGitHub
> +, fetchpatch

This (`fetchpatch`) can be removed now
