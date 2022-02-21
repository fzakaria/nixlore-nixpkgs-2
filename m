From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: rename name to pname&version
Date: Mon, 21 Feb 2022 22:47:37 +0000
Message-ID: <161280.rc811464912@nixpkgs.nixlore.dev>
In-Reply-To: <161280.patch.826c21549169@nixpkgs.nixlore.dev>
References: <161280@nixpkgs.nixlore.dev> <161280.patch.826c21549169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161280#discussion_r811464912
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libsnark/default.nix b/pkgs/development/libraries/libsnark/default.nix
> @@ -1,18 +1,17 @@
>  { lib, stdenv, fetchFromGitHub, cmake, pkg-config, openssl, boost, gmp, procps }:
>  
>  let
> -  rev = "9e6b19ff15bc19fba5da1707ba18e7f160e5ed07";
>  in stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation rec {
```
