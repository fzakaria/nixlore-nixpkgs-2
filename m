From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubberband: 1.8.2 -> 1.9.0.
Date: Wed, 06 Jan 2021 12:41:42 +0000
Message-ID: <108576.rc552570001@nixpkgs.nixlore.dev>
In-Reply-To: <108576.patch.5e726b8506d9@nixpkgs.nixlore.dev>
References: <108576@nixpkgs.nixlore.dev> <108576.patch.5e726b8506d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108576#discussion_r552570001
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rubberband/default.nix b/pkgs/development/libraries/rubberband/default.nix
> @@ -3,25 +3,16 @@
> [...]
>  
>    nativeBuildInputs = [ pkgconfig ];
>    buildInputs = [ libsamplerate libsndfile fftw vamp-plugin-sdk ladspaH ];
>  
> -  # https://github.com/breakfastquay/rubberband/issues/17
> -  # In master, but there hasn't been an official release
> -  patches = [
> -    (fetchpatch {

Please remove fetchpatch from inputs.
