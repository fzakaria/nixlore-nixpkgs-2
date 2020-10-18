From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imv: enable LIBNSGIF and LIBJPEG backends
Date: Sun, 18 Oct 2020 16:27:07 +0000
Message-ID: <100821.rc507183126@nixpkgs.nixlore.dev>
In-Reply-To: <100821.rc506950452@nixpkgs.nixlore.dev>
References: <100821@nixpkgs.nixlore.dev> <100821.rc506950452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100821#discussion_r507183126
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

Thanks for the pointer to `nixpkgs-fmt`, I ran that instead and pushed the changes
