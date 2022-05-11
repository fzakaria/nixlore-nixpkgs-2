From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ssocr: unstable-2018-08-11 -> 2.22.1
Date: Wed, 11 May 2022 23:37:51 +0000
Message-ID: <172444.rc870832120@nixpkgs.nixlore.dev>
In-Reply-To: <172444.patch.cf4c7f3861fc@nixpkgs.nixlore.dev>
References: <172444@nixpkgs.nixlore.dev> <172444.patch.cf4c7f3861fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172444#discussion_r870832120
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ssocr/default.nix b/pkgs/applications/misc/ssocr/default.nix
> @@ -1,17 +1,18 @@
> -{ lib, stdenv, fetchFromGitHub, imlib2, libX11 }:
> +{ lib, stdenv, fetchFromGitHub, imlib2, libX11, pkg-config }:
>  
>  stdenv.mkDerivation {

```suggestion
stdenv.mkDerivation rec {
```
