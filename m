From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aseq2json: init at 2018-04-28
Date: Mon, 08 Feb 2021 23:00:09 +0000
Message-ID: <112416.rc572437963@nixpkgs.nixlore.dev>
In-Reply-To: <112416.patch.fbc669e12f62@nixpkgs.nixlore.dev>
References: <112416@nixpkgs.nixlore.dev> <112416.patch.fbc669e12f62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112416#discussion_r572437963
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/aseq2json/default.nix b/pkgs/os-specific/linux/aseq2json/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, lib, fetchFromGitHub, pkg-config, alsaLib, glib, json-glib }:
> +
> +let
> +  repository = fetchFromGitHub {

Removing that let in here and using sourceRoot makes the package more similar to other packages which saves headaches in the long run.
