From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] indi: update and fix dependencies
Date: Sun, 31 Jul 2022 05:28:41 +0000
Message-ID: <176839.rc933927842@nixpkgs.nixlore.dev>
In-Reply-To: <176839.rc933927234@nixpkgs.nixlore.dev>
References: <176839@nixpkgs.nixlore.dev> <176839.rc933927234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176839#discussion_r933927842
X-GitHub-Login: spacekitteh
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

Not really, just was following the existing convention. I've made this change.
