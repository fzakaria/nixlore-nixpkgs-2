From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] exim: add DMARC support
Date: Fri, 24 Jul 2020 05:51:51 +0000
Message-ID: <93357.rc459863575@nixpkgs.nixlore.dev>
In-Reply-To: <93357.rc456880450@nixpkgs.nixlore.dev>
References: <93357@nixpkgs.nixlore.dev> <93357.rc456880450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93357#discussion_r459863575
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libopendmarc/default.nix b/pkgs/development/libraries/libopendmarc/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, fetchFromGitHub, autoreconfHook, libmilter }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "libopendmarc";

Ack on the directory. But upstream calls the project `opendmarc` and not `libopendmarc`, so to me `opendmarc` is more appropriate as `pname` and the directory name (thus `development/libraries/opendmarc`).
