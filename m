From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vgmstream: r1050-3448-g77cc431b -> r1702-5534-ab6139c11
Date: Thu, 03 Feb 2022 13:14:54 +0000
Message-ID: <156522.rc798550214@nixpkgs.nixlore.dev>
In-Reply-To: <156522.rc797528249@nixpkgs.nixlore.dev>
References: <156522@nixpkgs.nixlore.dev> <156522.rc797528249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156522#discussion_r798550214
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

Hmmm, I could modify the update script to only run if it's been a week (or some interval) since the last commit. Would that be acceptable?

I'd much prefer to keep the version format as-is (to match upstream) though. At the very least, even if the version is changed to unstable-XXXX-XX-XX, I'd like to keep the version string so it can be passed through as a `#define`.
