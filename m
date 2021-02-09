From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eiskaltdcpp: 2.2.10 -> 2.4.1
Date: Tue, 09 Feb 2021 22:08:13 +0000
Message-ID: <112555.rc573281850@nixpkgs.nixlore.dev>
In-Reply-To: <112555.patch.0de41becab1b@nixpkgs.nixlore.dev>
References: <112555@nixpkgs.nixlore.dev> <112555.patch.0de41becab1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112555#discussion_r573281850
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/eiskaltdcpp/default.nix b/pkgs/applications/networking/p2p/eiskaltdcpp/default.nix
> @@ -1,47 +1,24 @@
> -{ lib, stdenv, fetchFromGitHub, cmake, pkg-config, qt4, boost, bzip2, libX11
> +{ lib, stdenv, fetchFromGitHub, cmake, pkg-config, boost, bzip2, libX11
> +, mkDerivation, qtbase, qttools, qtmultimedia, qtscript
>  , fetchpatch, libiconv, pcre-cpp, libidn, lua5, miniupnpc, aspell, gettext }:

```suggestion
, libiconv, pcre-cpp, libidn, lua5, miniupnpc, aspell, gettext }:
```
