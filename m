From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mumble,murmur: 1.3.4 -> 1.4.231
Date: Thu, 24 Feb 2022 14:43:01 +0000
Message-ID: <161663.rc813947403@nixpkgs.nixlore.dev>
In-Reply-To: <161663.patch.c267e9ce37dd@nixpkgs.nixlore.dev>
References: <161663@nixpkgs.nixlore.dev> <161663.patch.c267e9ce37dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161663#discussion_r813947403
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
> @@ -1,62 +1,39 @@
> [...]
>  , avahi, boost, libopus, libsndfile, protobuf, speex, libcap
>  , alsa-lib, python3
>  , rnnoise
>  , jackSupport ? false, libjack2
>  , speechdSupport ? false, speechd
>  , pulseSupport ? false, libpulseaudio
> -, iceSupport ? false, zeroc-ice
> +, pipewireSupport ? false, pipewire

Can we enable this by default? Many people are running native Pipewire already.
