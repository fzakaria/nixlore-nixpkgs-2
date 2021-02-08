From: "rileyinman" <rileyinman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iosevka: 3.7.1 -> 4.5.0, revise build plan system
Date: Mon, 08 Feb 2021 18:26:12 +0000
Message-ID: <111878.rc572271335@nixpkgs.nixlore.dev>
In-Reply-To: <111878.rc572252848@nixpkgs.nixlore.dev>
References: <111878@nixpkgs.nixlore.dev> <111878.rc572252848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111878#discussion_r572271335
X-GitHub-Login: rileyinman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/iosevka/default.nix b/pkgs/data/fonts/iosevka/default.nix
> @@ -1,24 +1,45 @@
> -{ stdenv, lib, pkgs, fetchFromGitHub, nodejs, nodePackages, ttfautohint-nox
> +{ stdenv, lib, pkgs, fetchFromGitHub, nodejs, nodePackages, remarshal
> +, ttfautohint-nox
>    # Custom font set options.
>    # https://typeof.net/Iosevka/customizer
> -  #
> +
> +  # Can be a raw toml string, or a nix config.

Fair enough! Looks like I also have to fix node conflicts, so I'll do both in one go.
