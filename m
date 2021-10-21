From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedv: init at 1.6.1
Date: Thu, 21 Oct 2021 10:04:52 +0000
Message-ID: <142368.rc733521641@nixpkgs.nixlore.dev>
In-Reply-To: <142368.rc733142192@nixpkgs.nixlore.dev>
References: <142368@nixpkgs.nixlore.dev> <142368.rc733142192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142368#discussion_r733521641
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lpcnetfreedv/default.nix b/pkgs/development/libraries/lpcnetfreedv/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, stdenv, fetchFromGitHub, fetchurl, cmake, codec2 }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "lpcnetfreedv";
> +  version = "0dc5935bbf49ff3ba3c9654cc2f802838ebbaead";

Thanks. I’ll correct it.

FreeDV does unfortunately not build with the latest release.
