From: "rileyinman" <rileyinman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iosevka: 3.7.1 -> 4.5.0, revise build plan system
Date: Mon, 08 Feb 2021 01:11:48 +0000
Message-ID: <111878.rc571732747@nixpkgs.nixlore.dev>
In-Reply-To: <111878.rc571504085@nixpkgs.nixlore.dev>
References: <111878@nixpkgs.nixlore.dev> <111878.rc571504085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111878#discussion_r571732747
X-GitHub-Login: rileyinman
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

Hmm, possibly. I'd need to experiment a bit with remarshal to make sure I can create a good example config, since I think the toml format has changed since the last update.
