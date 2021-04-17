From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] featherpad: 0.10.0 -> 0.18.0
Date: Sat, 17 Apr 2021 16:04:24 +0000
Message-ID: <119675.rc615271734@nixpkgs.nixlore.dev>
In-Reply-To: <119675.patch.e3843d421ff3@nixpkgs.nixlore.dev>
References: <119675@nixpkgs.nixlore.dev> <119675.patch.e3843d421ff3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119675#discussion_r615271734
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/featherpad/default.nix b/pkgs/applications/editors/featherpad/default.nix
> @@ -1,23 +1,24 @@
> -{ lib, mkDerivation, pkg-config, qmake, qttools, qtbase, qtsvg, qtx11extras, fetchFromGitHub }:
> +{ lib, mkDerivation, cmake, hunspell, pkg-config, qttools, qtbase, qtsvg, qtx11extras
> +, fetchFromGitHub }:
>  mkDerivation rec {

```suggestion
, fetchFromGitHub }:

mkDerivation rec {
```
