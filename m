From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cpprestsdk: init at 2.10.18
Date: Sun, 31 Oct 2021 20:58:10 +0000
Message-ID: <143876.rc739875347@nixpkgs.nixlore.dev>
In-Reply-To: <143876.patch.83e8331fca85@nixpkgs.nixlore.dev>
References: <143876@nixpkgs.nixlore.dev> <143876.patch.83e8331fca85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143876#discussion_r739875347
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cpprestsdk/default.nix b/pkgs/development/libraries/cpprestsdk/default.nix
> @@ -0,0 +1,28 @@
> +{ lib, stdenv, fetchFromGitHub, cmake, boost165, openssl, zlib, gcc9
> +}:
> +
> +
> +
> +stdenv.mkDerivation {

```suggestion
{ lib, stdenv, fetchFromGitHub, cmake, boost165, openssl, zlib, gcc9 }:

stdenv.mkDerivation {
```
