From: "emattiza" <emattiza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] otel-cli: 0.0.20 -> 0.1.0
Date: Fri, 03 Feb 2023 00:27:37 +0000
Message-ID: <214237.rc1095227160@nixpkgs.nixlore.dev>
In-Reply-To: <214237.rc1095198517@nixpkgs.nixlore.dev>
References: <214237@nixpkgs.nixlore.dev> <214237.rc1095198517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214237#discussion_r1095227160
X-GitHub-Login: emattiza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/otel-cli/default.nix b/pkgs/tools/misc/otel-cli/default.nix
> @@ -1,24 +1,28 @@
> -{ lib, bash, buildGoModule, fetchFromGitHub, getent, stdenv }:
> +{ lib, bash, buildGoModule, fetchFromGitHub, getent, stdenv, nix-update-script }:

should be sorted now? got stdenv at the end there
