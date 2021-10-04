From: "luna-spirito" <luna-spirito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oni2: init at 0.5.7
Date: Mon, 04 Oct 2021 20:13:48 +0000
Message-ID: <136101.rc721684796@nixpkgs.nixlore.dev>
In-Reply-To: <136101.rc721682810@nixpkgs.nixlore.dev>
References: <136101@nixpkgs.nixlore.dev> <136101.rc721682810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136101#discussion_r721684796
X-GitHub-Login: luna-spirito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/oni2/common.nix b/pkgs/applications/editors/oni2/common.nix
> @@ -0,0 +1,252 @@
> +{ lib, stdenv, nodePackages
> +# Fetch dependencies
> +, fetchFromGitHub, gitMinimal, curlMinimal, cacert, yarn, unzip, xorg, nodejs
> +, ripgrep, fontconfig, libGL, libGLU, ncurses, acl, harfbuzz, libjpeg, expat
> +, icu58, libpng
> +# Build
> +, jq, perl, makeWrapper, bash, which, nasm, python, gn, ninja, cmake, clang

No, we can't. Fetcher for `esy_skia` requires python2.
