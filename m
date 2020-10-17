From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imv: enable LIBNSGIF and LIBJPEG backends
Date: Sat, 17 Oct 2020 14:48:08 +0000
Message-ID: <100821.rc506950452@nixpkgs.nixlore.dev>
In-Reply-To: <100821.patch.132052674773@nixpkgs.nixlore.dev>
References: <100821@nixpkgs.nixlore.dev> <100821.patch.132052674773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100821#discussion_r506950452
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

Did you run this file into a formatter? If there is no particular reason I would keep fewer packages per line, to make the diff easier to read.
