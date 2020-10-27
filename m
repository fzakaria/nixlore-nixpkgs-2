From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flasm: init at 1.64
Date: Tue, 27 Oct 2020 15:56:05 +0000
Message-ID: <101828.rc512816279@nixpkgs.nixlore.dev>
In-Reply-To: <101828.rc512530094@nixpkgs.nixlore.dev>
References: <101828@nixpkgs.nixlore.dev> <101828.rc512530094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101828#discussion_r512816279
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flasm/default.nix b/pkgs/development/compilers/flasm/default.nix
> @@ -0,0 +1,40 @@
> +{ stdenv, fetchurl, unzip, bison, flex, gperf, zlib }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "flasm";
> +  version = "1.64";
> +
> +  src = fetchurl {
> +    url = "https://www.nowrap.de/download/flasm16src.zip";

Unfortunately all zips on the official website seem to have only 16 in the name.
