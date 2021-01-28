From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scenebuilder: init at 15.0.1 + scenic-view: init at 11.0.2
Date: Thu, 28 Jan 2021 00:26:26 +0000
Message-ID: <110398.rc565735775@nixpkgs.nixlore.dev>
In-Reply-To: <110398.patch.ddfc9e0dc3dd@nixpkgs.nixlore.dev>
References: <110398@nixpkgs.nixlore.dev> <110398.patch.ddfc9e0dc3dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110398#discussion_r565735775
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/scenic-view/default.nix b/pkgs/development/tools/scenic-view/default.nix
> @@ -0,0 +1,105 @@
> +{ lib, stdenv, fetchFromGitHub, jdk, jre, gradleGen, makeDesktopItem, copyDesktopItems, perl, writeText, runtimeShell, makeWrapper }:

```suggestion
{ lib, stdenv, fetchFromGitHub, jdk, gradleGen, makeDesktopItem, copyDesktopItems, perl, writeText, runtimeShell, makeWrapper }:
```
