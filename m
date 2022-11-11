From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apgdiff: init at 2.7.0
Date: Fri, 11 Nov 2022 02:57:40 +0000
Message-ID: <200615.rc1019787697@nixpkgs.nixlore.dev>
In-Reply-To: <200615.patch.9d14bfb7d5f4@nixpkgs.nixlore.dev>
References: <200615@nixpkgs.nixlore.dev> <200615.patch.9d14bfb7d5f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200615#discussion_r1019787697
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/apgdiff/default.nix b/pkgs/development/tools/database/apgdiff/default.nix
> @@ -0,0 +1,31 @@
> +{ lib, stdenv, fetchurl, makeWrapper, jre }:
> +let version = "2.7.0";

Don't let SuperSandro hear it, but if you want to parameterize `version`, use `finalAttrs`-style, like in the Bochs expression.
