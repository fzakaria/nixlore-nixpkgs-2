From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nimpackages / buildNimPackage
Date: Sun, 05 Sep 2021 09:17:10 +0000
Message-ID: <136489.rc702393936@nixpkgs.nixlore.dev>
In-Reply-To: <136489.rc702265459@nixpkgs.nixlore.dev>
References: <136489@nixpkgs.nixlore.dev> <136489.rc702265459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136489#discussion_r702393936
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/nim-packages/build-nim-package/default.nix b/pkgs/development/nim-packages/build-nim-package/default.nix
> @@ -0,0 +1,56 @@
> +{ lib, stdenv, nim }:
> +
> +let
> +  nim_builder = stdenv.mkDerivation {

Yes, it will probably need some adjustsments in the future.
