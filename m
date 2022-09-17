From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] directoryListingUpdater: init; enlightenment.enlightenment: add update script
Date: Sat, 17 Sep 2022 14:30:02 +0000
Message-ID: <191369.rc973592101@nixpkgs.nixlore.dev>
In-Reply-To: <191369.patch.767b1fd5da95@nixpkgs.nixlore.dev>
References: <191369@nixpkgs.nixlore.dev> <191369.patch.767b1fd5da95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191369#discussion_r973592101
X-GitHub-Login: SuperSandro2000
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

```suggestion
, httpUpdater
```
