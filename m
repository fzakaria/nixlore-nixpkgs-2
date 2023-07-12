From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] johnny-reborn: init at unstable-2020-12-06
Date: Wed, 12 Jul 2023 01:05:54 +0000
Message-ID: <242958.rc1260440495@nixpkgs.nixlore.dev>
In-Reply-To: <242958.patch.417565c1e7db@nixpkgs.nixlore.dev>
References: <242958@nixpkgs.nixlore.dev> <242958.patch.417565c1e7db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242958#discussion_r1260440495
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/johnny-reborn/with-data.nix b/pkgs/applications/misc/johnny-reborn/with-data.nix
> @@ -0,0 +1,55 @@
> +{ lib, stdenv, fetchFromGitHub, fetchzip, makeWrapper, johnny-reborn_engine }:
> +stdenv.mkDerivation {

```suggestion
{ lib
, stdenvNoCC
, fetchFromGitHub
, fetchzip
, johnny-reborn_engine
, makeWrapper
}:

stdenvNoCC.mkDerivation {
```
