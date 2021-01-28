From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scenebuilder: init at 15.0.1 + scenic-view: init at 11.0.2
Date: Thu, 28 Jan 2021 00:25:35 +0000
Message-ID: <110398.rc565735452@nixpkgs.nixlore.dev>
In-Reply-To: <110398.patch.91e408f47f0f@nixpkgs.nixlore.dev>
References: <110398@nixpkgs.nixlore.dev> <110398.patch.91e408f47f0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110398#discussion_r565735452
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/scenebuilder/default.nix b/pkgs/development/tools/scenebuilder/default.nix
> @@ -0,0 +1,112 @@
> +{ lib, stdenv, fetchFromGitHub, jdk, jre, gradleGen, makeDesktopItem, copyDesktopItems, perl, writeText, runtimeShell, makeWrapper, glib, wrapGAppsHook }:

```suggestion
{ lib, stdenv, fetchFromGitHub, jdk, gradleGen, makeDesktopItem, copyDesktopItems, perl, writeText, runtimeShell, makeWrapper, glib, wrapGAppsHook }:
```
