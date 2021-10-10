From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signald: 0.13.1 -> 0.14.1 and add service
Date: Sun, 10 Oct 2021 18:27:41 +0000
Message-ID: <139472.rc725678779@nixpkgs.nixlore.dev>
In-Reply-To: <139472.patch.cb5186feead3@nixpkgs.nixlore.dev>
References: <139472@nixpkgs.nixlore.dev> <139472.patch.cb5186feead3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139472#discussion_r725678779
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signald/default.nix b/pkgs/applications/networking/instant-messengers/signald/default.nix
> @@ -1,26 +1,23 @@
> -{ lib, stdenv, fetchurl, fetchgit, jre_headless, coreutils, gradle_6, git, perl
> +{ lib, stdenv, fetchurl, fetchFromGitLab, jre_headless, coreutils, gradle_6, git, perl
>  , makeWrapper }:
>  
>  let
>    pname = "signald";

```suggestion
```
