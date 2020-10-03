From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pyads: init at 3.2.2
Date: Sat, 03 Oct 2020 15:27:46 +0000
Message-ID: <99479.rc499157221@nixpkgs.nixlore.dev>
In-Reply-To: <99479.patch.1c44f88e115f@nixpkgs.nixlore.dev>
References: <99479@nixpkgs.nixlore.dev> <99479.patch.1c44f88e115f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99479#discussion_r499157221
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/adslib/default.nix b/pkgs/development/libraries/adslib/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "adslib";
> +  version = "c457b60d61d73325837ca50be2cc997c4792d481";

In case of no tags we name versions `unstable-YYYY-MM-DD`.
