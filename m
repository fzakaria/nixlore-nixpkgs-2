From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iosevka: 3.7.1 -> 4.5.0, revise build plan system
Date: Mon, 08 Feb 2021 01:15:36 +0000
Message-ID: <111878.rc571733289@nixpkgs.nixlore.dev>
In-Reply-To: <111878.rc571504085@nixpkgs.nixlore.dev>
References: <111878@nixpkgs.nixlore.dev> <111878.rc571504085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111878#discussion_r571733289
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/iosevka/default.nix b/pkgs/data/fonts/iosevka/default.nix
> @@ -1,17 +1,15 @@
> [...]
> -#
> -#   design = [
> -#     "sans"
> -#     "expanded"
> -#   ];
> -# };
> +{ stdenv, lib, pkgs, fetchFromGitHub, nodejs, nodePackages, ttfautohint-nox
> +  # Custom font set options.

FWIW, here's the diff of what I had to change for the new TOML format: https://github.com/cole-h/nixos-config/commit/e46afa14cdbb139479c55726a94aa6c636fa8c54#diff-3d5395ae157ba194b854b966a6fd5b9ac3fa1c5d5e1dc606f639a18c9056cf41L90-L118
