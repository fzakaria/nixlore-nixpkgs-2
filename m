From: "tcbravo" <tcbravo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ashuffle: init at version 3.4.0
Date: Fri, 29 May 2020 23:21:28 +0000
Message-ID: <89186.rc432779667@nixpkgs.nixlore.dev>
In-Reply-To: <89186.rc432771216@nixpkgs.nixlore.dev>
References: <89186@nixpkgs.nixlore.dev> <89186.rc432771216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89186#discussion_r432779667
X-GitHub-Login: tcbravo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ashuffle/default.nix b/pkgs/applications/audio/ashuffle/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchgit, cmake, git, pkg-config, mpd_clientlib, meson, ninja }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "ashuffle";
> +  version = "3.4.0";
> +
> +  src = fetchgit {

Good point, I did not see the `fetchSubmodules` option.
