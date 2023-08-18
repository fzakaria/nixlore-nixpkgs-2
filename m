From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotify-player: make build options configurable
Date: Fri, 18 Aug 2023 13:18:21 +0000
Message-ID: <218394.rc1298443167@nixpkgs.nixlore.dev>
In-Reply-To: <218394.patch.8e53e1bae7f3@nixpkgs.nixlore.dev>
References: <218394@nixpkgs.nixlore.dev> <218394.patch.8e53e1bae7f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218394#discussion_r1298443167
X-GitHub-Login: dit7ya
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

Can we add other possible audio-backends here as a comment?
