From: "Milo123459" <Milo123459@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bun: Add auto-updater script
Date: Wed, 21 Sep 2022 16:43:01 +0000
Message-ID: <192265.rc976766383@nixpkgs.nixlore.dev>
In-Reply-To: <192265.rc976762876@nixpkgs.nixlore.dev>
References: <192265@nixpkgs.nixlore.dev> <192265.rc976762876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192265#discussion_r976766383
X-GitHub-Login: Milo123459
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/bun/default.nix b/pkgs/development/web/bun/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenvNoCC, callPackage, fetchurl, autoPatchelfHook, unzip, openssl, lib }:
> +{ stdenvNoCC, callPackage, fetchurl, autoPatchelfHook, unzip, openssl, lib, writeShellScript, curl, jq, common-updater-scripts }:
>  let
>    dists = {

~~I have pushed my current implementation of doing this, but I'm not exactly sure how to get the platforms now.~~

Solved
