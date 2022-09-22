From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bun: Add auto-updater script
Date: Thu, 22 Sep 2022 00:35:11 +0000
Message-ID: <192265.rc977084124@nixpkgs.nixlore.dev>
In-Reply-To: <192265.patch.0a08b8a83e5c@nixpkgs.nixlore.dev>
References: <192265@nixpkgs.nixlore.dev> <192265.patch.0a08b8a83e5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192265#discussion_r977084124
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/bun/default.nix b/pkgs/development/web/bun/default.nix
> @@ -1,40 +1,10 @@
> [...]
> -    };
> -
> -    aarch64-linux = {
> -      arch = "aarch64";
> -      shortName = "linux";
> -      sha256 = "sha256-KSC4gdsJZJoPjMEs+VigVuqlUDhg4sL054WRlAbB+eA=";
> -    };
> +{ stdenvNoCC, callPackage, fetchurl, autoPatchelfHook, unzip, openssl, lib, writeShellScript, curl, jq, common-updater-scripts }:

Too long.
Please put one attribute per line:

```suggestion
{ lib
, stdenvNoCC
, callPackage
, fetchurl
, autoPatchelfHook
, unzip
, openssl
, writeShellScript
, curl
, jq
, common-updater-scripts
}:
```
