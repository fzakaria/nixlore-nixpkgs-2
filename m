From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] pkgs/development: switch to fetchFromGitHub part 5
Date: Mon, 01 Nov 2021 15:25:15 +0000
Message-ID: <144128.rc740300123@nixpkgs.nixlore.dev>
In-Reply-To: <144128.patch.60cee1103dc0@nixpkgs.nixlore.dev>
References: <144128@nixpkgs.nixlore.dev> <144128.patch.60cee1103dc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144128#discussion_r740300123
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/luabind/default.nix b/pkgs/development/libraries/luabind/default.nix
> @@ -1,11 +1,13 @@
> -{lib, stdenv, fetchurl, boost-build, lua, boost}:
> +{ lib, stdenv, fetchFromGitHub, boost-build, lua, boost }:
>  
>  stdenv.mkDerivation {
>    name = "luabind-0.9.1";

```suggestion
  pname = "luabind";
  version = "0.9.1";

```
