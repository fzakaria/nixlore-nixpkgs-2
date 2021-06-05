From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vgmstream: init at r1050-3738-g7cfa1f29
Date: Sat, 05 Jun 2021 21:32:10 +0000
Message-ID: <125492.rc646038377@nixpkgs.nixlore.dev>
In-Reply-To: <125492.rc644847897@nixpkgs.nixlore.dev>
References: <125492@nixpkgs.nixlore.dev> <125492.rc644847897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125492#discussion_r646038377
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/vgmstream/default.nix b/pkgs/applications/audio/vgmstream/default.nix
> @@ -0,0 +1,36 @@
> +{ stdenv, lib, fetchFromGitHub, cmake, pkg-config
> +, mpg123, ffmpeg, libvorbis, libao, jansson
> +}:
> +stdenv.mkDerivation rec {
> +  pname   = "vgmstream";
> +  version = "r1050-3738-g7cfa1f29";

Maybe you want to ask upstream how they think this should be packaged and updated because I have no good idea right now.
