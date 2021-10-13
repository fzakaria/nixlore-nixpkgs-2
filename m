From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulumi-bin: make ld_library_path editing optional
Date: Wed, 13 Oct 2021 08:27:32 +0000
Message-ID: <136304.rc727822290@nixpkgs.nixlore.dev>
In-Reply-To: <136304.patch.f33fee8d4750@nixpkgs.nixlore.dev>
References: <136304@nixpkgs.nixlore.dev> <136304.patch.f33fee8d4750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136304#discussion_r727822290
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pulumi/default.nix b/pkgs/tools/admin/pulumi/default.nix
> @@ -1,9 +1,11 @@
> -{ lib, stdenv, fetchurl, autoPatchelfHook, makeWrapper }:
> +{ lib, stdenv, fetchurl, autoPatchelfHook, makeWrapper, preserveLdLibraryPath ? false }:

```suggestion
{ lib, stdenv, fetchurl, autoPatchelfHook, makeWrapper, preserveLdLibraryPath ? false }:
```
