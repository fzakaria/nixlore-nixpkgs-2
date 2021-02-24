From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {partition-manager,libsForQt5.kpmcore}: 3.3.1 -> 4.2.0 and fix build
Date: Wed, 24 Feb 2021 23:29:02 +0000
Message-ID: <114016.rc582380213@nixpkgs.nixlore.dev>
In-Reply-To: <114016.patch.2e024cb867c5@nixpkgs.nixlore.dev>
References: <114016@nixpkgs.nixlore.dev> <114016.patch.2e024cb867c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114016#discussion_r582380213
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kpmcore/default.nix b/pkgs/development/libraries/kpmcore/default.nix
> @@ -1,33 +1,46 @@
> -{ stdenv, lib, fetchurl, extra-cmake-modules
> -, qtbase, kio
> -, libatasmart, parted
> -, util-linux }:
> +{ stdenv, lib, pkgs, fetchurl, fetchpatch, extra-cmake-modules

```suggestion
{ stdenv, lib, fetchurl, fetchpatch, extra-cmake-modules
```
