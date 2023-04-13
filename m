From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dssp: 4.0.5 -> 4.2.2.1
Date: Thu, 13 Apr 2023 22:31:29 +0000
Message-ID: <221957.rc1166088226@nixpkgs.nixlore.dev>
In-Reply-To: <221957.patch.c97834adb518@nixpkgs.nixlore.dev>
References: <221957@nixpkgs.nixlore.dev> <221957.patch.c97834adb518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221957#discussion_r1166088226
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcifpp/default.nix b/pkgs/development/libraries/libcifpp/default.nix
> @@ -1,19 +1,23 @@
> -{ lib, stdenv, fetchFromGitHub, boost, cmake, }:
> +{ lib, stdenv, fetchFromGitHub, boost, cmake, zlib, }:

```suggestion
{ lib, stdenv, fetchFromGitHub, boost, cmake, zlib }:
```
