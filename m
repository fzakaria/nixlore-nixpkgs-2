From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tdesktop: 2.7.5 -> 2.8.0
Date: Sat, 26 Jun 2021 16:58:20 +0000
Message-ID: <128219.rc659192436@nixpkgs.nixlore.dev>
In-Reply-To: <128219.rc659191301@nixpkgs.nixlore.dev>
References: <128219@nixpkgs.nixlore.dev> <128219.rc659191301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128219#discussion_r659192436
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix
> @@ -59,7 +48,8 @@ in mkDerivation rec {
>      qtbase qtimageformats gtk3 libsForQt5.kwayland libsForQt5.libdbusmenu enchant2 lz4 xxHash
>      dee ffmpeg openalSoft minizip libopus alsa-lib libpulseaudio range-v3
>      tl-expected hunspell glibmm webkitgtk
> -    tg_owt libtgvoip
> +    libtgvoip rnnoise abseil-cpp extra-cmake-modules

With Telegram-Desktop nothing's weird :o xD (SCNR)

Anyway, not sure if it worked previously, I've never used that functionality myself (in fact I luckily don't really have to use Telegram anymore so I'll probably remove myself as maintainer soon - I'm currently just maintaining it because I haven't found a replacement yet but this update required much more effort than expected...).

Thanks a lot for the information though :) Hopefully someone how uses that functionality can have a look at it. This might explain #126285.
