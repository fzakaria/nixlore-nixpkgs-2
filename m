From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradio3_8: 3.8.2.0 -> 3.8.3.0
Date: Sun, 04 Apr 2021 18:24:06 +0000
Message-ID: <118347.rc606837005@nixpkgs.nixlore.dev>
In-Reply-To: <118347.patch.525420ef36e5@nixpkgs.nixlore.dev>
References: <118347@nixpkgs.nixlore.dev> <118347.patch.525420ef36e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118347#discussion_r606837005
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/gnuradio/3.8.nix b/pkgs/applications/radio/gnuradio/3.8.nix
> @@ -262,23 +267,4 @@ stdenv.mkDerivation rec {
>        ${removeReferencesTo}/bin/remove-references-to -t ${python} $out/lib/cmake/gnuradio/GnuradioConfig.cmake
>      ''
>    ;
> -  patches = [
> -    # Don't install python referencing files if python support is disabled.
> -    # See: https://github.com/gnuradio/gnuradio/pull/3839
> -    (fetchpatch {

Please remove fetchpatch from inputs.
