From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tdesktop: 2.7.5 -> 2.8.0
Date: Sun, 27 Jun 2021 10:49:35 +0000
Message-ID: <128219.rc659301717@nixpkgs.nixlore.dev>
In-Reply-To: <128219.rc659191301@nixpkgs.nixlore.dev>
References: <128219@nixpkgs.nixlore.dev> <128219.rc659191301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128219#discussion_r659301717
X-GitHub-Login: ilya-fedin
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

libtgvoip's webrtc has another, older API, are you sure it can't modify the same structures when it's calling this API?
