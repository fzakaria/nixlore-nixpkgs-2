From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] DelayArchitect: init at unstable-2022-01-16
Date: Wed, 02 Mar 2022 15:06:19 +0000
Message-ID: <162426.rc817782967@nixpkgs.nixlore.dev>
In-Reply-To: <162426.r897706691@nixpkgs.nixlore.dev>
References: <162426@nixpkgs.nixlore.dev> <162426.r897706691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162426#discussion_r817782967
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/DelayArchitect/default.nix b/pkgs/applications/audio/DelayArchitect/default.nix
> @@ -0,0 +1,40 @@
> +{ lib, stdenv, fetchFromGitHub, libGL, libX11, libXext, libXrandr, libXinerama, libXcursor, freetype, alsa-lib, cmake, pkg-config, gcc-unwrapped }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "DelayArchitect";
> +  version = "unstable-16-01-2022";

> If a package is not a release but a commit from a repository, then the version part of the name _must_ be the date of that (fetched) commit. The date _must_ be in `"YYYY-MM-DD"` format. Also append `"unstable"` to the name - e.g., `"pkgname-unstable-2014-09-23"`.

Should be `unstable-2022-01-16`
