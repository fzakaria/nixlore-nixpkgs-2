From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] indi: update and fix dependencies
Date: Sun, 31 Jul 2022 05:21:17 +0000
Message-ID: <176839.rc933927234@nixpkgs.nixlore.dev>
In-Reply-To: <176839.patch.31291f01a263@nixpkgs.nixlore.dev>
References: <176839@nixpkgs.nixlore.dev> <176839.patch.31291f01a263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176839#discussion_r933927234
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/astronomy/indilib/indi-firmware.nix b/pkgs/development/libraries/science/astronomy/indilib/indi-firmware.nix
> @@ -45,9 +48,33 @@ stdenv.mkDerivation rec {
> [...]
> +    for f in \
> +     indi-qsi/CMakeLists.txt \
> +     indi-dsi/CMakeLists.txt \
> +     indi-armadillo-platypus/CMakeLists.txt \
> +     indi-orion-ssg3/CMakeLists.txt \
> +     libqhy/CMakeLists.txt \
> +     libfishcamp/CMakeLists.txt \
> +     libsbig/CMakeLists.txt \

This can probably be changed to `*/CMakeLists.txt` without issue -- was there a reason you didn't do this?
