From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kaufkauflist: init at 1.0.0
Date: Fri, 13 Jan 2023 07:38:21 +0000
Message-ID: <208964.rc1069036399@nixpkgs.nixlore.dev>
In-Reply-To: <208964.rc1068227014@nixpkgs.nixlore.dev>
References: <208964@nixpkgs.nixlore.dev> <208964.rc1068227014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208964#discussion_r1069036399
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kaufkauflist/default.nix b/pkgs/applications/misc/kaufkauflist/default.nix
> @@ -0,0 +1,51 @@
> +{ lib, buildGoModule, fetchFromGitHub, esbuild, buildNpmPackage, fetchFromGitea }:
> +
> +let
> +  esbuild' = esbuild.override {
> +    buildGoModule = args: buildGoModule (args // rec {

> buildNpmPackage doesn't have it because you're compiling for the host system.

Because kaufkauflist is compiled to web?
