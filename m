From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bsp-layout: init at unstable-2021-05-10
Date: Sat, 29 May 2021 17:08:36 +0000
Message-ID: <124878.rc641961485@nixpkgs.nixlore.dev>
In-Reply-To: <124878.patch.c844ab7eff23@nixpkgs.nixlore.dev>
References: <124878@nixpkgs.nixlore.dev> <124878.patch.c844ab7eff23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124878#discussion_r641961485
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bsp-layout/default.nix b/pkgs/tools/misc/bsp-layout/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, fetchFromGitHub, lib, pkgs }:

```suggestion
{ stdenv, fetchFromGitHub, lib, bspwm, makeWrapper, git, bc }:
```
