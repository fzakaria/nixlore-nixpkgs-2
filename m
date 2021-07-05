From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Arcan environment
Date: Mon, 05 Jul 2021 23:59:39 +0000
Message-ID: <128970.rc664159958@nixpkgs.nixlore.dev>
In-Reply-To: <128970.rc664071887@nixpkgs.nixlore.dev>
References: <128970@nixpkgs.nixlore.dev> <128970.rc664071887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128970#discussion_r664159958
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/arcan/default.nix b/pkgs/desktops/arcan/default.nix
> @@ -0,0 +1,42 @@
> +{ callPackage, lib, pkgs }:
> +
> +rec {
> +  # Dependencies
> +
> +  espeak = pkgs.espeak-ng;
> +  ffmpeg = pkgs.ffmpeg-full;
> +  harfbuzz = pkgs.harfbuzzFull;

I am merely using them as aliases.
