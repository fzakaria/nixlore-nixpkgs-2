From: "xyven1" <xyven1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotify-player: make build options configurable
Date: Fri, 18 Aug 2023 15:02:37 +0000
Message-ID: <218394.rc1298557676@nixpkgs.nixlore.dev>
In-Reply-To: <218394.rc1298443167@nixpkgs.nixlore.dev>
References: <218394@nixpkgs.nixlore.dev> <218394.rc1298443167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218394#discussion_r1298557676
X-GitHub-Login: xyven1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotify-player/default.nix b/pkgs/applications/audio/spotify-player/default.nix
> @@ -8,6 +8,16 @@
>  , dbus
>  , fontconfig
>  , libsixel
> +
> +# build options
> +, withStreaming ? true
> +, withDaemon ? true
> +, withAudioBackend ? "rodio"

yep, lets do that
