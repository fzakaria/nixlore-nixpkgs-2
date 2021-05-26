From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] inkscape: 1.0.2 -> 1.1
Date: Wed, 26 May 2021 06:52:04 +0000
Message-ID: <124333.rc639446997@nixpkgs.nixlore.dev>
In-Reply-To: <124333.patch.413d9271507d@nixpkgs.nixlore.dev>
References: <124333@nixpkgs.nixlore.dev> <124333.patch.413d9271507d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124333#discussion_r639446997
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
> @@ -91,6 +83,10 @@ stdenv.mkDerivation rec {
>        --replace "call('ps2pdf'" "call('${ghostscript}/bin/ps2pdf'"
>      patchShebangs share/templates
>      patchShebangs man/fix-roff-punct
> +
> +    # double-conversion is a dependency of 2geom

I have opened an upstream bug, could you please add a link to the comment? https://gitlab.com/inkscape/inkscape/-/issues/2508
