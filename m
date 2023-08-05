From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scenebuilder: 15.0.1 -> 20.0.0, enable javaFX and webkit
Date: Sat, 05 Aug 2023 21:39:22 +0000
Message-ID: <239254.rc1285126401@nixpkgs.nixlore.dev>
In-Reply-To: <239254.rc1285107983@nixpkgs.nixlore.dev>
References: <239254@nixpkgs.nixlore.dev> <239254.rc1285107983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239254#discussion_r1285126401
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/scenic-view/default.nix b/pkgs/development/tools/scenic-view/default.nix
> @@ -1,5 +1,10 @@
> -{ lib, stdenv, fetchFromGitHub, jdk, gradle_7, makeDesktopItem, copyDesktopItems, perl, writeText, runtimeShell, makeWrapper }:
> +{ lib, stdenv, fetchFromGitHub, openjdk, openjfx, gradle_7, makeDesktopItem, perl, writeText, makeWrapper }:

You're right, it should be added into `nativeBuildInputs`.
