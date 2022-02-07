From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vgmstream: r1050-3448-g77cc431b -> r1702-5534-ab6139c11
Date: Mon, 07 Feb 2022 01:06:21 +0000
Message-ID: <156522.rc800261885@nixpkgs.nixlore.dev>
In-Reply-To: <156522.rc797528249@nixpkgs.nixlore.dev>
References: <156522@nixpkgs.nixlore.dev> <156522.rc797528249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156522#discussion_r800261885
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/vgmstream/default.nix b/pkgs/applications/audio/vgmstream/default.nix
> @@ -1,23 +1,29 @@
> [...]
> -, mpg123, ffmpeg, libvorbis, libao, jansson
> +, mpg123, ffmpeg, libvorbis, libao, jansson, speex
>  }:
>  stdenv.mkDerivation rec {
> -  pname   = "vgmstream";
> -  version = "r1050-3448-g77cc431b";
> +  pname = "vgmstream";
> +  version = "r1702-5534-ab6139c11";

> Hmmm, I could modify the update script to only run if it's been a week (or some interval) since the last commit. Would that be acceptable?

Yeah, we could do that to prevent excessive updates.
