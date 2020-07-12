From: "f4814" <f4814@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpm-tools: Specify dependencies and wrap executables
Date: Sun, 12 Jul 2020 16:05:36 +0000
Message-ID: <92966.rc453334384@nixpkgs.nixlore.dev>
In-Reply-To: <92966.rc453322113@nixpkgs.nixlore.dev>
References: <92966@nixpkgs.nixlore.dev> <92966.rc453322113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92966#discussion_r453334384
X-GitHub-Login: f4814
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/bpm-tools/default.nix b/pkgs/tools/audio/bpm-tools/default.nix
> @@ -1,8 +1,18 @@
> [...]
> +  flac,
> +  id3v2,
> +  vorbis-tools,
> +  makeWrapper
>  }:
>  
> +let
> +  path = lib.makeBinPath [ gnuplot sox flac id3v2 vorbis-tools ];

Fixed it
