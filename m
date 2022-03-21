From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/12]_firefox:_spring_cleaning_=F0=9F=A6=8A?=
Date: Mon, 21 Mar 2022 20:47:25 +0000
Message-ID: <165161.rc831529458@nixpkgs.nixlore.dev>
In-Reply-To: <165161.rc831524894@nixpkgs.nixlore.dev>
References: <165161@nixpkgs.nixlore.dev> <165161.rc831524894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165161#discussion_r831529458
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -18,7 +18,7 @@
>  , hunspell, libevent, libstartup_notification
>  , libvpx
>  , libwebp
> -, icu, libpng, glib, pciutils
> +, icu, libpng_apng, glib, pciutils

The same is true for `libjpeg_turbo` then.
