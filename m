From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] plexamp: add darwin pkgs
Date: Wed, 09 Aug 2023 12:53:00 +0000
Message-ID: <248091.rc1288436226@nixpkgs.nixlore.dev>
In-Reply-To: <248091.patch.8f04c60280a7@nixpkgs.nixlore.dev>
References: <248091@nixpkgs.nixlore.dev> <248091.patch.8f04c60280a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248091#discussion_r1288436226
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/plexamp/default.nix b/pkgs/applications/audio/plexamp/default.nix
> @@ -1,41 +1,22 @@
> -{ lib, fetchurl, appimageTools, pkgs }:
> +{ lib
> +, stdenv
> +, callPackage
> +, ...

```suggestion
```
