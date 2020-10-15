From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tdesktop: 2.3.0 -> 2.4.3 and enable webrtc
Date: Thu, 15 Oct 2020 08:03:27 +0000
Message-ID: <100450.rc505306604@nixpkgs.nixlore.dev>
In-Reply-To: <100450.patch.6374e2a840e2@nixpkgs.nixlore.dev>
References: <100450@nixpkgs.nixlore.dev> <100450.patch.6374e2a840e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100450#discussion_r505306604
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix
> @@ -44,6 +47,7 @@ mkDerivation rec {
>      qtbase qtimageformats gtk3 libsForQt5.libdbusmenu enchant2 lz4 xxHash
>      dee ffmpeg openalSoft minizip libopus alsaLib libpulseaudio range-v3
>      tl-expected hunspell
> +    tg_owt tg_owt.src # Source is used for include directories.

Huh, is not installing the includes like you do sufficient?
