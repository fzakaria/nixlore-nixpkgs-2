From: "akshatagarwl" <akshatagarwl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libjwt: init at 1.12.1
Date: Fri, 26 Feb 2021 13:28:51 +0000
Message-ID: <114459.rc583637771@nixpkgs.nixlore.dev>
In-Reply-To: <114459.rc583630389@nixpkgs.nixlore.dev>
References: <114459@nixpkgs.nixlore.dev> <114459.rc583630389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114459#discussion_r583637771
X-GitHub-Login: akshatagarwl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libjwt/default.nix b/pkgs/development/libraries/libjwt/default.nix
> @@ -0,0 +1,21 @@
> +{ stdenv, lib, fetchurl, autoreconfHook, pkg-config, jansson, openssl }:

`fetchFromGitHub` is a better way to fetch than `fetchurl`
Source: https://nixos.org/manual/nixpkgs/stable/#sec-sources
