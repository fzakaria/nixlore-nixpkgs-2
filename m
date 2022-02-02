From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vgmstream: r1050-3448-g77cc431b -> r1702-5534-ab6139c11
Date: Wed, 02 Feb 2022 13:55:49 +0000
Message-ID: <156522.rc797630180@nixpkgs.nixlore.dev>
In-Reply-To: <156522.rc797528249@nixpkgs.nixlore.dev>
References: <156522@nixpkgs.nixlore.dev> <156522.rc797528249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156522#discussion_r797630180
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

We could, but that goes against the mission "to make nixpkgs the most up-to-date repository of software in the world by the most ridiculous margin possible" ;)

On a more serious note, how do we handle other fast-moving packages that don't tag releases? Is there some sort of official policy on it?
