From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgmetrics: 1.12.0 -> 1.13.0
Date: Wed, 25 May 2022 20:31:59 +0000
Message-ID: <174509.rc882090840@nixpkgs.nixlore.dev>
In-Reply-To: <174509.patch.e81a247cb6bf@nixpkgs.nixlore.dev>
References: <174509@nixpkgs.nixlore.dev> <174509.patch.e81a247cb6bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174509#discussion_r882090840
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pgmetrics/default.nix b/pkgs/tools/misc/pgmetrics/default.nix
> @@ -1,17 +1,17 @@
> -{ lib, buildGoModule, fetchFromGitHub }:
> +{ lib, buildGo118Module, fetchFromGitHub }:
>  
> -buildGoModule rec {
> +buildGo118Module rec {

Please override that in top-level so that it can be dropped more easily when 1.18 becomes the default go version.
