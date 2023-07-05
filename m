From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xv: init at 4.1.1
Date: Wed, 05 Jul 2023 22:41:18 +0000
Message-ID: <241396.rc1253724677@nixpkgs.nixlore.dev>
In-Reply-To: <241396.patch.4dd813ffa0c8@nixpkgs.nixlore.dev>
References: <241396@nixpkgs.nixlore.dev> <241396.patch.4dd813ffa0c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241396#discussion_r1253724677
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/xv/default.nix b/pkgs/applications/graphics/xv/default.nix
> @@ -0,0 +1,29 @@
> +{ lib, stdenv, fetchFromGitHub,
> +  cmake, xorg, libpng, libwebp, libtiff, libjpeg, jasper,
> +  }:

To minimize the diff on dependency renames and additions the list is usually one attribute per line. Otherwise LGTM.
