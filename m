From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spike: move test to installCheck phase
Date: Mon, 01 Nov 2021 20:02:38 +0000
Message-ID: <143832.rc740493117@nixpkgs.nixlore.dev>
In-Reply-To: <143832.patch.bc71dc23699d@nixpkgs.nixlore.dev>
References: <143832@nixpkgs.nixlore.dev> <143832.patch.bc71dc23699d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143832#discussion_r740493117
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/spike/default.nix b/pkgs/applications/virtualization/spike/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, fetchgit, dtc, nixosTests, fetchpatch }:
> +{ lib, stdenv, fetchgit, dtc, fetchpatch, which }:

```suggestion
{ lib, stdenv, fetchgit, dtc, fetchpatch }:
```
