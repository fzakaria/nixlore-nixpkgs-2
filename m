From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scala-cli: init at 0.0.7
Date: Mon, 25 Oct 2021 13:30:32 +0000
Message-ID: <142850.rc735601014@nixpkgs.nixlore.dev>
In-Reply-To: <142850.patch.49193f4ad3b5@nixpkgs.nixlore.dev>
References: <142850@nixpkgs.nixlore.dev> <142850.patch.49193f4ad3b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142850#discussion_r735601014
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/scala-cli/default.nix b/pkgs/development/tools/build-managers/scala-cli/default.nix
> @@ -0,0 +1,63 @@
> +{ stdenv, coreutils, lib, installShellFiles, system, zlib, autoPatchelfHook, makeSetupHook, fetchurl }:
> +let

```suggestion
{ stdenv, coreutils, lib, installShellFiles, system, zlib, autoPatchelfHook, makeSetupHook, fetchurl }:

let
```
