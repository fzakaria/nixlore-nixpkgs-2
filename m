From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] in-formant: init at 2021-06-30
Date: Mon, 15 Nov 2021 10:25:03 +0000
Message-ID: <139230.rc749187536@nixpkgs.nixlore.dev>
In-Reply-To: <139230.patch.e694aebd1057@nixpkgs.nixlore.dev>
References: <139230@nixpkgs.nixlore.dev> <139230.patch.e694aebd1057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139230#discussion_r749187536
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/in-formant/default.nix b/pkgs/applications/audio/in-formant/default.nix
> @@ -0,0 +1,45 @@
> +{ stdenv, cmake, lib, fetchFromGitHub, qt5, fftw, libtorch-bin, portaudio, eigen
> +, xorg, pkg-config, autoPatchelfHook, soxr
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "in-formant";
> +  version = "2021-06-30";

This should be prefixed with unstable-
