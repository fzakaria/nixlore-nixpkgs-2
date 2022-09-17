From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] directoryListingUpdater: init; enlightenment.enlightenment: add update script
Date: Sat, 17 Sep 2022 15:32:31 +0000
Message-ID: <191369.rc973598176@nixpkgs.nixlore.dev>
In-Reply-To: <191369.rc973592101@nixpkgs.nixlore.dev>
References: <191369@nixpkgs.nixlore.dev> <191369.rc973592101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191369#discussion_r973598176
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/enlightenment/enlightenment/default.nix b/pkgs/desktops/enlightenment/enlightenment/default.nix
> @@ -17,6 +17,8 @@
>  , waylandSupport ? false, wayland-protocols, xwayland
>  , bluetoothSupport ? true, bluez5
>  , pulseSupport ? !stdenv.isDarwin, libpulseaudio
> +
> +, httpUpdater

Done.
