From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pgjwt: unstable-2021-11-13 -> unstable-2023-03-02
Date: Wed, 13 Sep 2023 12:25:02 +0000
Message-ID: <254474.rc1324432430@nixpkgs.nixlore.dev>
In-Reply-To: <254474.rc1322017522@nixpkgs.nixlore.dev>
References: <254474@nixpkgs.nixlore.dev> <254474.rc1322017522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254474#discussion_r1324432430
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgjwt.nix b/pkgs/servers/sql/postgresql/ext/pgjwt.nix
> @@ -1,14 +1,14 @@
> -{ lib, stdenv, fetchFromGitHub, postgresql }:
> +{ lib, stdenv, fetchFromGitHub, postgresql, unstableGitUpdater }:
>  
>  stdenv.mkDerivation {
>    pname = "pgjwt";
> -  version = "unstable-2021-11-13";
> +  version = "unstable-2023-03-02";

unfortunately, upstream doesn't create releases https://github.com/michelp/pgjwt/issues/5
