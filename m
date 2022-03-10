From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mokutil: init at 0.5.0
Date: Thu, 10 Mar 2022 15:51:25 +0000
Message-ID: <163434.rc823868232@nixpkgs.nixlore.dev>
In-Reply-To: <163434.rc823866026@nixpkgs.nixlore.dev>
References: <163434@nixpkgs.nixlore.dev> <163434.rc823866026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163434#discussion_r823868232
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/mokutil/default.nix b/pkgs/tools/security/mokutil/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, lib, fetchFromGitHub, autoreconfHook, pkg-config, openssl, efivar, keyutils }:
> +stdenv.mkDerivation rec {

meant to request changes not approve
