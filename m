From: "zendo" <zendo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmmp: 1.4.4 -> 2.1.2
Date: Mon, 28 Nov 2022 11:39:30 +0000
Message-ID: <200723.rc1033437531@nixpkgs.nixlore.dev>
In-Reply-To: <200723.rc1033410820@nixpkgs.nixlore.dev>
References: <200723@nixpkgs.nixlore.dev> <200723.rc1033410820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200723#discussion_r1033437531
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/qmmp/default.nix b/pkgs/applications/audio/qmmp/default.nix
> @@ -28,30 +26,32 @@
> [...]
>        # output plugins
> -      alsa-lib libpulseaudio
> +      alsa-lib libpulseaudio pipewire
>        # effect plugins
>        libsamplerate
>      ];
>  
> +  dontWrapQtApps = true;

The previous version also don't have `wrapQtAppsHook`, it looks fine.
