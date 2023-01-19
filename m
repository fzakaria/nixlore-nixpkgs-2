From: "tehmatt" <tehmatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flac2all: init at version 5.1
Date: Thu, 19 Jan 2023 03:32:11 +0000
Message-ID: <206026.rc1080774081@nixpkgs.nixlore.dev>
In-Reply-To: <206026.rc1080607663@nixpkgs.nixlore.dev>
References: <206026@nixpkgs.nixlore.dev> <206026.rc1080607663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206026#discussion_r1080774081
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

Binaries - do you have an example of what "wrappers are preferred" means?
