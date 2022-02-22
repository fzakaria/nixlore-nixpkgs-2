From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update liquidsoap to 2.0.5
Date: Tue, 22 Feb 2022 12:47:46 +0000
Message-ID: <140777.rc811909062@nixpkgs.nixlore.dev>
In-Reply-To: <140777.rc800528850@nixpkgs.nixlore.dev>
References: <140777@nixpkgs.nixlore.dev> <140777.rc800528850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140777#discussion_r811909062
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ffmpeg/ffmpeg-swscale.nix b/pkgs/development/ocaml-modules/ffmpeg/ffmpeg-swscale.nix
> @@ -0,0 +1,21 @@
> +{ lib, buildDunePackage, dune-configurator, pkg-config, fetchFromGitHub
> +, ffmpeg-base ? import ./base.nix { inherit lib fetchFromGitHub; }

ffmpeg-base isn't explictly provided all the time, but like, I guess it could be? Feel free to expand on what you mean
