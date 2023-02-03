From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] otel-cli: 0.0.20 -> 0.1.0
Date: Fri, 03 Feb 2023 00:29:22 +0000
Message-ID: <214237.rc1095227886@nixpkgs.nixlore.dev>
In-Reply-To: <214237.rc1095198517@nixpkgs.nixlore.dev>
References: <214237@nixpkgs.nixlore.dev> <214237.rc1095198517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214237#discussion_r1095227886
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/otel-cli/default.nix b/pkgs/tools/misc/otel-cli/default.nix
> @@ -1,24 +1,28 @@
> -{ lib, bash, buildGoModule, fetchFromGitHub, getent, stdenv }:
> +{ lib, bash, buildGoModule, fetchFromGitHub, getent, stdenv, nix-update-script }:

I like to sort things, so it is obvious where new elements go, and discovery is easy, but I am not sure what the official stance is
