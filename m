From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qhull: 2016.1 -> 2020.2
Date: Sat, 24 Apr 2021 21:21:38 +0000
Message-ID: <120531.rc619711369@nixpkgs.nixlore.dev>
In-Reply-To: <120531.rc619703167@nixpkgs.nixlore.dev>
References: <120531@nixpkgs.nixlore.dev> <120531.rc619703167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120531#discussion_r619711369
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qhull/default.nix b/pkgs/development/libraries/qhull/default.nix
> @@ -1,13 +1,14 @@
>  { lib, stdenv, fetchFromGitHub, cmake }:
>  
> -stdenv.mkDerivation {
> -  name = "qhull-2016.1";
> +stdenv.mkDerivation rec {
> +  pname = "qhull";
> +  version = "8.0.2";

Judging by the phrase "Qhull 8.0.2 (2020.2 candidate)" on their github, the fact that 2020.2 was tagged a week after v8.0.2 (at the same commit), and that many v releases do not have a year release it seems that v releases are like release candidates and yearly releases are stable.

Please fix the commit title, currently it says "1016.1" instead of "2016.1".
