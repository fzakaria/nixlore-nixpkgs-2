From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Citra: Refactor & Update
Date: Wed, 12 Jan 2022 16:46:19 +0000
Message-ID: <152936.rc783257526@nixpkgs.nixlore.dev>
In-Reply-To: <152936.rc782539692@nixpkgs.nixlore.dev>
References: <152936@nixpkgs.nixlore.dev> <152936.rc782539692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152936#discussion_r783257526
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/citra/base.nix b/pkgs/misc/emulators/citra/base.nix
> @@ -0,0 +1,195 @@
> [...]
> +    "-DENABLE_FFMPEG_VIDEO_DUMPER=ON"
> +    "-DENABLE_QT_TRANSLATION=ON"
> +    "-DUSE_SYSTEM_BOOST=ON"
> +    "-GNinja"
> +    "-Wno-dev"
> +    "-DUSE_DISCORD_PRESENCE=${if discordSupport then "ON" else "OFF"}"
> +    "-DENABLE_WEB_SERVICE=${if onlineSupport then "ON" else "OFF"}"
> +    (if fdkSupport     then "-DENABLE_FDK=ON"           else "-DENABLE_FFMPEG_AUDIO_DECODER=ON")

Thanks!
