From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owncast: 0.0.13 -> 0.1.1
Date: Fri, 28 Jul 2023 22:27:43 +0000
Message-ID: <243867.rc1278135883@nixpkgs.nixlore.dev>
In-Reply-To: <243867.patch.413d0afd094a@nixpkgs.nixlore.dev>
References: <243867@nixpkgs.nixlore.dev> <243867.patch.413d0afd094a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243867#discussion_r1278135883
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/owncast/default.nix b/pkgs/servers/owncast/default.nix
> @@ -1,43 +1,34 @@
> -{ lib, buildGoModule, fetchFromGitHub, nixosTests, bash, which, ffmpeg, makeWrapper, coreutils, ... }:
> -
> -buildGoModule rec {
> +{
> +  lib
> +  ,buildGoModule
> +  ,callPackage

This formatting is weird, standard formatting would be like

```suggestion
{ lib
, buildGoModule
, callPackage
```
