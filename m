From: "blargg" <blargg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yadm: 2.5.0 -> 3.1.0
Date: Wed, 28 Apr 2021 02:18:29 +0000
Message-ID: <120018.rc621758883@nixpkgs.nixlore.dev>
In-Reply-To: <120018.rc620136824@nixpkgs.nixlore.dev>
References: <120018@nixpkgs.nixlore.dev> <120018.rc620136824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120018#discussion_r621758883
X-GitHub-Login: blargg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/yadm/default.nix b/pkgs/applications/version-management/yadm/default.nix
> @@ -1,17 +1,19 @@
> -{ lib, stdenv, fetchFromGitHub, git, gnupg }:
> +{ lib, stdenv, fetchFromGitHub, git, gnupg, installShellFiles }:
>  
> -let version = "2.5.0"; in
> +let version = "3.1.0"; in
>  stdenv.mkDerivation {
>    pname = "yadm";
>    inherit version;

Done.
