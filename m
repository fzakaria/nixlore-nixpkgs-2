From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Arcan environment
Date: Mon, 05 Jul 2021 17:52:05 +0000
Message-ID: <128970.rc664071887@nixpkgs.nixlore.dev>
In-Reply-To: <128970.patch.f3b1c8cee30e@nixpkgs.nixlore.dev>
References: <128970@nixpkgs.nixlore.dev> <128970.patch.f3b1c8cee30e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128970#discussion_r664071887
X-GitHub-Login: SuperSandro2000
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

I think we should inherit them and list them as inputs instead of using pkgs.
