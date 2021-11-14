From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stargate: init at 21.11.5
Date: Sun, 14 Nov 2021 21:11:22 +0000
Message-ID: <145153.rc748910099@nixpkgs.nixlore.dev>
In-Reply-To: <145153.rc748901798@nixpkgs.nixlore.dev>
References: <145153@nixpkgs.nixlore.dev> <145153.rc748901798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145153#discussion_r748910099
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/stargate/default.nix b/pkgs/applications/audio/stargate/default.nix
> @@ -0,0 +1,169 @@
> [...]
> +    rubberband
> +    stargate-libcds
> +    file
> +  ]
> +  ++ lib.lists.optional stdenv.isLinux alsa-lib
> +  ++ lib.lists.optional ffmpegSupport ffmpeg
> +  ++ lib.lists.optional lameSupport lame
> +  ++ lib.lists.optional vorbisToolsSupport vorbis-tools;

@SuperSandro2000 i personally find this confusing since is not documented this way
