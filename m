From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] volumeicon: use github as source
Date: Sun, 31 Jul 2022 17:16:02 +0000
Message-ID: <184253.rc934015683@nixpkgs.nixlore.dev>
In-Reply-To: <184253.patch.6a84883df0b6@nixpkgs.nixlore.dev>
References: <184253@nixpkgs.nixlore.dev> <184253.patch.6a84883df0b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184253#discussion_r934015683
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/volumeicon/default.nix b/pkgs/tools/audio/volumeicon/default.nix
> @@ -1,24 +1,42 @@
> -{ pkgs, fetchurl, lib, stdenv, gtk3, pkg-config, intltool, alsa-lib }:
> +{ pkgs, fetchFromGitHub, lib, stdenv

```suggestion
{ fetchFromGitHub, lib, stdenv
```
