From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] deadbeef 1.8.4 -> 1.9.1
Date: Tue, 28 Jun 2022 17:42:31 +0000
Message-ID: <173484.rc908775461@nixpkgs.nixlore.dev>
In-Reply-To: <173484.rc908474799@nixpkgs.nixlore.dev>
References: <173484@nixpkgs.nixlore.dev> <173484.rc908474799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173484#discussion_r908775461
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/deadbeef/default.nix b/pkgs/applications/audio/deadbeef/default.nix
> @@ -26,7 +29,7 @@
>  , osdSupport ? true, dbus
>  # output plugins
>  , alsaSupport ? true, alsa-lib
> -, pulseSupport ? config.pulseaudio or stdenv.isLinux, libpulseaudio
> +, pulseSupport ? true, libpulseaudio

The point is people allergic to PulseAudio can set `nixpkgs.config.pulseaudio = false;` and it will disable PulseAudio support globally.
