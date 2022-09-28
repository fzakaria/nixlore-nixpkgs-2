From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] master_me: init at unstable-2022-09-28
Date: Wed, 28 Sep 2022 18:27:03 +0000
Message-ID: <193364.rc982734888@nixpkgs.nixlore.dev>
In-Reply-To: <193364.rc982707379@nixpkgs.nixlore.dev>
References: <193364@nixpkgs.nixlore.dev> <193364.rc982707379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193364#discussion_r982734888
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/master_me/default.nix b/pkgs/applications/audio/master_me/default.nix
> @@ -0,0 +1,40 @@
> +{ lib, stdenv, fetchFromGitHub, libGL, libX11, libXext, libXrandr, libXinerama, libXcursor, freetype, alsa-lib, cmake, pkg-config, gcc-unwrapped, python3 }:

I'm working on it, but I ran a nix profile command, and now ``nix-env -f $NIXPKGS -iA master_me`` doesn't work anymore: ``error: profile '/nix/var/nix/profiles/per-user/bart/profile' is incompatible with 'nix-env'; please use 'nix profile' instead``.
