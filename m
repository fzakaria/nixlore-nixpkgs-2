From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] babashka: use upstream version of Clojure tools
Date: Wed, 27 Sep 2023 08:36:35 +0000
Message-ID: <257473.rc1338261365@nixpkgs.nixlore.dev>
In-Reply-To: <257473.rc1337626280@nixpkgs.nixlore.dev>
References: <257473@nixpkgs.nixlore.dev> <257473.rc1337626280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257473#discussion_r1338261365
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/babashka/wrapped.nix b/pkgs/development/interpreters/babashka/wrapped.nix
> @@ -16,26 +18,42 @@
>    # https://github.com/NixOS/nixpkgs/pull/248207
>  , withRlwrap ? false
>  }:
> -stdenvNoCC.mkDerivation (finalAttrs: {
> +stdenvNoCC.mkDerivation (finalAttrs: rec {

Thanks for the pointer!
