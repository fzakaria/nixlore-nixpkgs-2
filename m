From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] relpipe: init at 0.17.1
Date: Tue, 10 Aug 2021 05:59:22 +0000
Message-ID: <89787.rc685712956@nixpkgs.nixlore.dev>
In-Reply-To: <89787.rc549550728@nixpkgs.nixlore.dev>
References: <89787@nixpkgs.nixlore.dev> <89787.rc549550728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89787#discussion_r685712956
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/relpipe/default.nix b/pkgs/tools/text/relpipe/default.nix
> @@ -0,0 +1,188 @@
> +{ lib, stdenv, fetchhg, cmake, pkgconfig, installShellFiles, symlinkJoin,
> +  xercesc, libxmlxx, guile_2_2, unixODBC, python36, libjack2 }:

BTW why are you using python36? and not the default `python`?
