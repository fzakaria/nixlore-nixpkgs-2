From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vgmstream: r1050-3448-g77cc431b -> r1702-5534-ab6139c11
Date: Wed, 02 Feb 2022 12:11:13 +0000
Message-ID: <156522.rc797542547@nixpkgs.nixlore.dev>
In-Reply-To: <156522.rc797528249@nixpkgs.nixlore.dev>
References: <156522@nixpkgs.nixlore.dev> <156522.rc797528249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156522#discussion_r797542547
X-GitHub-Login: vs49688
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

vgmstream doesn't really have release tags. Their page says:
> Please note that our versions are simply generated every now and then from the latest commits. Automated builds should be as stable as possible.

My plan was to simply use whatever version is current whenever `nixpkgs-update` runs.
