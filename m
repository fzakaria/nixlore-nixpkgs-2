From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 86Box: init at 3.11
Date: Sat, 29 Apr 2023 23:38:24 +0000
Message-ID: <224564.rc1181141198@nixpkgs.nixlore.dev>
In-Reply-To: <224564.rc1174656787@nixpkgs.nixlore.dev>
References: <224564@nixpkgs.nixlore.dev> <224564.rc1174656787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224564#discussion_r1181141198
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/86box/default.nix b/pkgs/applications/emulators/86box/default.nix
> @@ -0,0 +1,74 @@
> +{ stdenv, lib, fetchFromGitHub, cmake, pkg-config, makeWrapper, freetype, SDL2
> +, glib, pcre2, openal, rtmidi, fluidsynth, jack2, alsa-lib, qt5, libvncserver
> +, discord-gamesdk, libpcap
> +
> +, enableDynarec ? with stdenv; isx86_32 || isx86_64 || isAarch64 || isAarch32
> +, enableNewDynarec ? with stdenv; enableDynarec && (isAarch64 || isAarch32)

Oh, yes, good catch but I think you got my general direction.
