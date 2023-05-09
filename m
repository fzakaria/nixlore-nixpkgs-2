From: "BeneSim" <BeneSim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] photoprism: 221118-e58fee0fb -> 230603-378d4746a
Date: Tue, 09 May 2023 06:06:15 +0000
Message-ID: <230373.rc1188172034@nixpkgs.nixlore.dev>
In-Reply-To: <230373.rc1186896047@nixpkgs.nixlore.dev>
References: <230373@nixpkgs.nixlore.dev> <230373.rc1186896047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230373#discussion_r1188172034
X-GitHub-Login: BeneSim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/photoprism/default.nix b/pkgs/servers/photoprism/default.nix
> @@ -62,6 +62,8 @@ stdenv.mkDerivation {
>        --set PHOTOPRISM_RAWTHERAPEE_BIN ${rawtherapee}/bin/rawtherapee-cli \
>        --set PHOTOPRISM_HEIFCONVERT_BIN ${libheif}/bin/heif-convert \
>        --set PHOTOPRISM_FFMPEG_BIN ${ffmpeg}/bin/ffmpeg \
> +      --set PHOTOPRISM_IMAGEMAGICK_BIN ${imagemagick}/bin/convert \
> +      --set PHOTOPRISM_RSVGCONVERT_BIN ${librsvg}/bin/rsvg-convert \

Wasn't aware that imagemagick was used this way :+1: Your suggestions sounds good, I guess I'd prefer if the module handles those runtime dependencies instead of a parameterized package. But this is for another PR :)
