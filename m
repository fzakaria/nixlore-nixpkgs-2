From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] f3d: init at 1.0.1
Date: Wed, 02 Sep 2020 15:51:19 +0000
Message-ID: <96934.rc482179094@nixpkgs.nixlore.dev>
In-Reply-To: <96934.rc481964599@nixpkgs.nixlore.dev>
References: <96934@nixpkgs.nixlore.dev> <96934.rc481964599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96934#discussion_r482179094
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/f3d/default.nix b/pkgs/applications/graphics/f3d/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, fetchgit, cmake, vtk_9, libX11, libGL, Cocoa, OpenGL }:
> +
> +stdenv.mkDerivation rec {
> +  name = "f3d";

Good catch, done.
