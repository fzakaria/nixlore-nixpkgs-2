From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imv: enable LIBNSGIF and LIBJPEG backends
Date: Sat, 17 Oct 2020 16:17:25 +0000
Message-ID: <100821.rc506958612@nixpkgs.nixlore.dev>
In-Reply-To: <100821.rc506950452@nixpkgs.nixlore.dev>
References: <100821@nixpkgs.nixlore.dev> <100821.rc506950452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100821#discussion_r506958612
X-GitHub-Login: markus1189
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

yes it's from `nixfmt`, I don't have a strong opinion though.  On the one hand in the future it might be better if `nixfmt` is used again, on the other side the diff is now a bit harder to read :shrug:
