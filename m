From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abricotine: init at 1.0.0
Date: Fri, 21 Jan 2022 01:57:04 +0000
Message-ID: <148175.rc789283397@nixpkgs.nixlore.dev>
In-Reply-To: <148175.rc789067491@nixpkgs.nixlore.dev>
References: <148175@nixpkgs.nixlore.dev> <148175.rc789067491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148175#discussion_r789283397
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/abricotine/default.nix b/pkgs/applications/editors/abricotine/default.nix
> @@ -0,0 +1,78 @@
> +{ stdenv, lib, fetchurl, copyDesktopItems, makeDesktopItem, makeWrapper
> +, writeText , electron }:
> +
> +let
> +  # This script is mandatory to make this application work
> +  # without user intervention. The reasoning is specified below:
> +  # https://github.com/NixOS/nixpkgs/issues/148152#issuecomment-983773905
> +  exec_script = writeText "exec_script" ''

Didn't know that one. Way more useful than `writeText`. Let me check.
