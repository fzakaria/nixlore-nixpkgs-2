From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6Packages.quazip: init
Date: Mon, 30 May 2022 20:51:18 +0000
Message-ID: <175084.rc885073484@nixpkgs.nixlore.dev>
In-Reply-To: <175084.patch.70b1bbd79995@nixpkgs.nixlore.dev>
References: <175084@nixpkgs.nixlore.dev> <175084.patch.70b1bbd79995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175084#discussion_r885073484
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/quazip/default.nix b/pkgs/development/libraries/quazip/default.nix
> @@ -1,4 +1,4 @@
> -{ fetchFromGitHub, lib, stdenv, zlib, qtbase, cmake, fixDarwinDylibNames }:
> +{ fetchFromGitHub, lib, stdenv, zlib, qtbase, qt5compat ? null , cmake, fixDarwinDylibNames }:

```suggestion
{ fetchFromGitHub, lib, stdenv, zlib, qtbase, qt5compat, cmake, fixDarwinDylibNames }:
```
