From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add roswell.
Date: Wed, 28 Apr 2021 11:54:51 +0000
Message-ID: <120763.rc622102443@nixpkgs.nixlore.dev>
In-Reply-To: <120763.r646964941@nixpkgs.nixlore.dev>
References: <120763@nixpkgs.nixlore.dev> <120763.r646964941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120763#discussion_r622102443
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/roswell/default.nix b/pkgs/development/roswell/default.nix
> @@ -0,0 +1,36 @@
> +{ lib, stdenv, fetchFromGitHub, curl, autoreconfHook, makeWrapper, sbcl}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "roswell";
> +  version = "21.01.14.108";
> +  src = fetchFromGitHub {

```suggestion

  src = fetchFromGitHub {
```
