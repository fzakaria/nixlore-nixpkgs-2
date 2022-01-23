From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dolphin-emu: make libpulseaudio a dependency by default
Date: Sun, 23 Jan 2022 15:37:56 +0000
Message-ID: <156243.rc790293441@nixpkgs.nixlore.dev>
In-Reply-To: <156243.rc790254019@nixpkgs.nixlore.dev>
References: <156243@nixpkgs.nixlore.dev> <156243.rc790254019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156243#discussion_r790293441
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/dolphin-emu/default.nix b/pkgs/misc/emulators/dolphin-emu/default.nix
> @@ -28,7 +28,7 @@
>  , curl
>  , lzo
>  , sfml
> -, libpulseaudio ? null
> +, libpulseaudio ? libpulseaudio

gotcha. For some reason my first installation of dolphin-emu wasn't finding any audio backend, so I rebuild it with that modification and it finally found audio backends including pulse... i'm not having that issue anymore though.
