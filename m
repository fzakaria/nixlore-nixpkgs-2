From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maintainers: add vilsol, latvia-eid-middleware: init at 2.1.1, eparakstitajs3: init at 1.7.1
Date: Fri, 01 Sep 2023 07:52:29 +0000
Message-ID: <252719.rc1312695731@nixpkgs.nixlore.dev>
In-Reply-To: <252719.patch.c8ee75e9fa24@nixpkgs.nixlore.dev>
References: <252719@nixpkgs.nixlore.dev> <252719.patch.c8ee75e9fa24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252719#discussion_r1312695731
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/eparakstitajs3/default.nix b/pkgs/applications/misc/eparakstitajs3/default.nix
> @@ -0,0 +1,116 @@
> +{ lib, pkgs, stdenv, fetchurl, buildFHSEnv, bash, writeText, makeDesktopItem, copyDesktopItems, writeScriptBin, runtimeShell, autoPatchelfHook }:

```suggestion
{
  lib,
  pkgs,
  stdenv,
  fetchurl,
  buildFHSEnv,
  bash,
  writeText,
  makeDesktopItem,
  copyDesktopItems,
  writeScriptBin,
  runtimeShell,
  autoPatchelfHook,
}:
```
