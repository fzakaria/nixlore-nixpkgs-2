From: "andyrichardson" <andyrichardson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add parsec gaming (desktop streaming)
Date: Fri, 11 Jun 2021 10:06:12 +0000
Message-ID: <126581.rc649856981@nixpkgs.nixlore.dev>
In-Reply-To: <126581.patch.c45a0489fbe7@nixpkgs.nixlore.dev>
References: <126581@nixpkgs.nixlore.dev> <126581.patch.c45a0489fbe7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126581#discussion_r649856981
X-GitHub-Login: andyrichardson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/parsec-gaming/default.nix b/pkgs/applications/misc/parsec-gaming/default.nix
> @@ -0,0 +1,32 @@
> +{ lib, stdenv, fetchurl, dpkg }:
> +
> +with lib;
> +
> +stdenv.mkDerivation {

Taken from [here](https://github.com/clefru/nur-packages/blob/master/pkgs/parsecgaming/default.nix) (with changes)
