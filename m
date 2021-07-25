From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.tcpip: 6.1.0 -> 6.2.0
Date: Sun, 25 Jul 2021 09:43:14 +0000
Message-ID: <131330.rc676117363@nixpkgs.nixlore.dev>
In-Reply-To: <131330.rc676100783@nixpkgs.nixlore.dev>
References: <131330@nixpkgs.nixlore.dev> <131330.rc676100783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131330#discussion_r676117363
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/tcpip/default.nix b/pkgs/development/ocaml-modules/tcpip/default.nix
> @@ -13,27 +13,15 @@
> [...]
>    src = fetchurl {
>      url = "https://github.com/mirage/mirage-${pname}/releases/download/v${version}/${pname}-v${version}.tbz";
> -    sha256 = "7b3ed2e1ca835c1cc65ac911bcb0de12ebc2b580dd195006bdea2cb387510474";
> +    sha256 = "d0f6e643ce04da808d5f977c5ab2422cdb4f67e7abdc46dd6776ceada7151e1b";
>    };
>  
> -  patches = [
> -    ./makefile-no-opam.patch

Thanks, done.
