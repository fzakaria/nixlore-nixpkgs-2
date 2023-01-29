From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flac2all: init at version 5.1
Date: Sun, 29 Jan 2023 13:48:21 +0000
Message-ID: <206026.rc1089964913@nixpkgs.nixlore.dev>
In-Reply-To: <206026.rc1080607663@nixpkgs.nixlore.dev>
References: <206026@nixpkgs.nixlore.dev> <206026.rc1080607663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206026#discussion_r1089964913
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/flac2all/default.nix b/pkgs/applications/audio/flac2all/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    # Hard requirements
> +    python3Packages.pyzmq
> +    flac
> +    lame
> +    # Optional deps
> +    opusTools
> +    vorbis-tools
> +    ffmpeg

Everything that uses makeWrapper. https://github.com/NixOS/nixpkgs/blob/5a893e22a00dd17d2318fe67fd56591876d36abb/pkgs/applications/audio/bespokesynth/default.nix#L124-L134
