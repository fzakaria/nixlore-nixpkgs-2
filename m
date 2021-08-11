From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabnine: 3.5.15 -> 3.5.37
Date: Wed, 11 Aug 2021 10:51:00 +0000
Message-ID: <133197.rc686717404@nixpkgs.nixlore.dev>
In-Reply-To: <133197.patch.816b3decda2c@nixpkgs.nixlore.dev>
References: <133197@nixpkgs.nixlore.dev> <133197.patch.816b3decda2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133197#discussion_r686717404
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/tabnine/default.nix b/pkgs/development/tools/tabnine/default.nix
> @@ -1,19 +1,20 @@
>  { stdenv, lib, fetchurl, unzip }:
>  
>  let
> -  version = "3.5.15";
> +  # You can check the latest version with `curl -sS https://update.tabnine.com/bundles/version`

Could we write an update script for this?
