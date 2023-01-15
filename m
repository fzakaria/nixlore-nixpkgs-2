From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] deepin(library): init at 20.8
Date: Sun, 15 Jan 2023 10:48:22 +0000
Message-ID: <210477.rc1070557565@nixpkgs.nixlore.dev>
In-Reply-To: <210477.patch.69f53fac1f41@nixpkgs.nixlore.dev>
References: <210477@nixpkgs.nixlore.dev> <210477.patch.69f53fac1f41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210477#discussion_r1070557565
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/default.nix b/pkgs/desktops/deepin/default.nix
> @@ -0,0 +1,52 @@
> +{ lib, pkgs, libsForQt5 }:
> +let
> +  functions = with pkgs.lib; rec {
> +    getPatchFrom' = commonRp:
> +      let
> +        rpstr = a: b: " --replace \"${a}\" \"${b}\"";

Don't use cryptic names. This is not C code, and even nowadays C code is way more readable...
