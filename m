From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imv: enable LIBNSGIF and LIBJPEG backends
Date: Sun, 18 Oct 2020 11:39:13 +0000
Message-ID: <100821.rc507108024@nixpkgs.nixlore.dev>
In-Reply-To: <100821.rc506950452@nixpkgs.nixlore.dev>
References: <100821@nixpkgs.nixlore.dev> <100821.rc506950452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100821#discussion_r507108024
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/imv/default.nix b/pkgs/applications/graphics/imv/default.nix
> @@ -1,46 +1,37 @@
> -{ stdenv, fetchFromGitHub
> -, freeimage, fontconfig, pkgconfig
> -, asciidoc, docbook_xsl, libxslt, cmocka
> -, librsvg, pango, libxkbcommon, wayland
> -, libGLU, icu
> -}:
> +{ stdenv, fetchFromGitHub, freeimage, fontconfig, pkgconfig, asciidoc

Uhm, the tools is pretty new and has still a few problems: there is at least another issue with function arguments, https://github.com/serokell/nixfmt/issues/46. This formatting, in particular, is in contrast with the Nixpkgs [guide](https://nixos.org/manual/nixpkgs/stable/#chap-conventions) and the general trend of keeping short lines, for example https://github.com/NixOS/nixpkgs/commit/786d9316ad2dd77ebc9e72e47f64698095b25962 https://github.com/NixOS/nixpkgs/commit/066412597a0c49ce0a77f47a9352420a09c80d59.

A more appropriate tool for Nixpkgs may be [nixpkgs-fmt](https://github.com/nix-community/nixpkgs-fmt).
