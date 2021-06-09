From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freshfetch: fix darwin build
Date: Wed, 09 Jun 2021 13:27:08 +0000
Message-ID: <126281.rc648300144@nixpkgs.nixlore.dev>
In-Reply-To: <126281.patch.2640519d63e5@nixpkgs.nixlore.dev>
References: <126281@nixpkgs.nixlore.dev> <126281.patch.2640519d63e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126281#discussion_r648300144
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/freshfetch/default.nix b/pkgs/tools/misc/freshfetch/default.nix
> @@ -1,4 +1,15 @@
> [...]
> +  fetchFromGitHub,
> +  fetchurl,
> +  Foundation,
> +  IOKit,
> +  lib,
> +  rustPlatform,
> +  stdenv,
> +}:

```suggestion
{ lib
, stdenv
, fetchFromGitHub
, fetchurl
, rustPlatform
, AppKit
, CoreFoundation
, DiskArbitration
, Foundation
, IOKit
}:
```
