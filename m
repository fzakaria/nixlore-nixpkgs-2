From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upgrade perforce packages: p4, p4v
Date: Sat, 11 Sep 2021 16:25:49 +0000
Message-ID: <110168.rc706632185@nixpkgs.nixlore.dev>
In-Reply-To: <110168.patch.161313006337@nixpkgs.nixlore.dev>
References: <110168@nixpkgs.nixlore.dev> <110168.patch.161313006337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110168#discussion_r706632185
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/p4v/default.nix b/pkgs/applications/version-management/p4v/default.nix
> @@ -1,12 +1,39 @@
> [...]
> +  syntax-highlighting,
> +  openssl,
> +  xkeyboard_config,
> +  patchelfUnstable,
> +  wrapQtAppsHook,
> +  writeText
> +}:
> +let

```suggestion
{ stdenv
, fetchurl
, lib,
, qtbase,
, qtwebengine
, qtdeclarative
, qtwebchannel
, syntax-highlighting
, openssl
, xkeyboard_config
, patchelfUnstable
, wrapQtAppsHook
, writeText
}:
let
```
