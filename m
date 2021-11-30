From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Vscode/vscodium add use wayland
Date: Tue, 30 Nov 2021 08:03:06 +0000
Message-ID: <147945.rc759017626@nixpkgs.nixlore.dev>
In-Reply-To: <147945.patch.913ad6c4a830@nixpkgs.nixlore.dev>
References: <147945@nixpkgs.nixlore.dev> <147945.patch.913ad6c4a830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147945#discussion_r759017626
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/vscodium.nix b/pkgs/applications/editors/vscode/vscodium.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, callPackage, fetchurl, nixosTests }:
> +{ lib, stdenv, callPackage, fetchurl, nixosTests, useWayland ? false}:

```suggestion
{ lib, stdenv, callPackage, fetchurl, nixosTests, useWayland ? false }:
```
