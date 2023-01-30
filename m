From: "tehmatt" <tehmatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flac2all: init at version 5.1
Date: Mon, 30 Jan 2023 00:09:43 +0000
Message-ID: <206026.rc1090083889@nixpkgs.nixlore.dev>
In-Reply-To: <206026.rc1080607663@nixpkgs.nixlore.dev>
References: <206026@nixpkgs.nixlore.dev> <206026.rc1080607663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206026#discussion_r1090083889
X-GitHub-Login: tehmatt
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

Oh thanks, that makes sense.  We want to set our own path rather than rely on the user's path along with propagated inputs.
