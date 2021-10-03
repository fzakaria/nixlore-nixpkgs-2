From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rewritefs: 2020-02-21 -> 2021-10-03
Date: Sun, 03 Oct 2021 20:08:01 +0000
Message-ID: <140402.rc720880103@nixpkgs.nixlore.dev>
In-Reply-To: <140402.patch.785d49fb982c@nixpkgs.nixlore.dev>
References: <140402@nixpkgs.nixlore.dev> <140402.patch.785d49fb982c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140402#discussion_r720880103
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rewritefs/default.nix b/pkgs/os-specific/linux/rewritefs/default.nix
> @@ -1,21 +1,18 @@
> -{ lib, stdenv, fetchFromGitHub, pkg-config, fuse3, fuse, pcre }:
> +{ lib, stdenv, fetchFromGitHub, pkg-config, fuse3, pcre }:
>  
>  stdenv.mkDerivation {
>    pname = "rewritefs";
> -  version = "2020-02-21";
> +  version = "2021-10-03";

missing unstable- prefix
