From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sage dependency updates
Date: Wed, 03 Mar 2021 01:03:50 +0000
Message-ID: <114881.rc586027973@nixpkgs.nixlore.dev>
In-Reply-To: <114881.patch.9723df462e30@nixpkgs.nixlore.dev>
References: <114881@nixpkgs.nixlore.dev> <114881.patch.9723df462e30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114881#discussion_r586027973
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arb/default.nix b/pkgs/development/libraries/arb/default.nix
> @@ -1,12 +1,12 @@
>  {lib, stdenv, fetchFromGitHub, mpir, gmp, mpfr, flint}:
>  stdenv.mkDerivation rec {

```suggestion
{ lib
, stdenv
, fetchFromGitHub
, mpir
, gmp
, mpfr
, flint
}:

stdenv.mkDerivation rec {
```

Just a suggestion.
