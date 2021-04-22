From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlitecpp: init 3.1.1
Date: Thu, 22 Apr 2021 17:08:53 +0000
Message-ID: <99063.rc618592087@nixpkgs.nixlore.dev>
In-Reply-To: <99063.rc618220570@nixpkgs.nixlore.dev>
References: <99063@nixpkgs.nixlore.dev> <99063.rc618220570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99063#discussion_r618592087
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sqlitecpp/default.nix b/pkgs/development/libraries/sqlitecpp/default.nix
> @@ -0,0 +1,31 @@
> +{ lib, stdenv, fetchFromGitHub, cmake, sqlite, cppcheck, gtest }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "SQLiteCpp";

@SuperSandro2000 thanks for the review. I noticed you comment this a lot. Is it a convention agreed upon in an RFC somewhere?
