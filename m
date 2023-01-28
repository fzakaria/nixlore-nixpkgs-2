From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kinfocenter: add required tools
Date: Sat, 28 Jan 2023 10:01:40 +0000
Message-ID: <212921.rc1089706077@nixpkgs.nixlore.dev>
In-Reply-To: <212921.rc1089551095@nixpkgs.nixlore.dev>
References: <212921@nixpkgs.nixlore.dev> <212921.rc1089551095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212921#discussion_r1089706077
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/kinfocenter/default.nix b/pkgs/desktops/plasma-5/kinfocenter/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +, kwidgetsaddons
> +, kxmlgui
> +, solid
> +, systemsettings
> +, dmidecode
> +, fwupd
> +, libraw1394
> +, libusb

You're right that it should be `libusb1`, but there is an alias defined for `libusb` so that should work too (I'm running it here. Maybe nixpkgs-review doesn't load the aliases?
