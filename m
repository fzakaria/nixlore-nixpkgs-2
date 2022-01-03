From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Citra: Refactor & Update
Date: Mon, 03 Jan 2022 20:03:07 +0000
Message-ID: <152936.rc777678448@nixpkgs.nixlore.dev>
In-Reply-To: <152936.rc777568948@nixpkgs.nixlore.dev>
References: <152936@nixpkgs.nixlore.dev> <152936.rc777568948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152936#discussion_r777678448
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/citra/base.nix b/pkgs/misc/emulators/citra/base.nix
> @@ -0,0 +1,215 @@
> [...]
> +, alsaSupport      ? stdenv.isLinux,                      alsa-lib      ? null
> +, discordSupport   ? true
> +, fdkSupport       ? true,                                fdk_aac       ? null
> +, jackaudioSupport ? true,                                libjack2      ? null
> +, onlineSupport    ? true
> +, pulseSupport     ? config.pulseaudio or stdenv.isLinux, libpulseaudio ? null
> +, sndioSupport     ? true,                                sndio         ? null
> +, udevSupport      ? stdenv.isLinux,                      udev          ? null

Corrected, thanks.
