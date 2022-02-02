From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vgmstream: r1050-3448-g77cc431b -> r1702-5534-ab6139c11
Date: Wed, 02 Feb 2022 15:13:48 +0000
Message-ID: <156522.rc797711503@nixpkgs.nixlore.dev>
In-Reply-To: <156522.rc797528249@nixpkgs.nixlore.dev>
References: <156522@nixpkgs.nixlore.dev> <156522.rc797528249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156522#discussion_r797711503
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

This just creates a lot of unnecessary commits which require a lot of reviewer resources with no real benefit. We do not need to be up to date to the day or hour.

> On a more serious note, how do we handle other fast-moving packages that don't tag releases? Is there some sort of official policy on it?

They are tagged unstable-XXXX-XX-XX and bumped at most once a week.
