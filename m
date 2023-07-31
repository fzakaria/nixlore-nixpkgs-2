From: "hexclover" <hexclover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdocker: init at 5.4
Date: Mon, 31 Jul 2023 04:35:04 +0000
Message-ID: <246238.rc1278784568@nixpkgs.nixlore.dev>
In-Reply-To: <246238.rc1278617448@nixpkgs.nixlore.dev>
References: <246238@nixpkgs.nixlore.dev> <246238.rc1278617448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246238#discussion_r1278784568
X-GitHub-Login: hexclover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/kdocker/default.nix b/pkgs/tools/X11/kdocker/default.nix
> @@ -0,0 +1,44 @@
> +{ stdenv, lib, qtbase, wrapQtAppsHook, fetchFromGitHub, qmake, qtx11extras, libX11, libXmu, libXpm }:

Done! Also fixed a mistake in the patching phase.
