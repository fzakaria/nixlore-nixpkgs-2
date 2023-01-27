From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kinfocenter: add required tools
Date: Fri, 27 Jan 2023 23:46:43 +0000
Message-ID: <212921.rc1089551095@nixpkgs.nixlore.dev>
In-Reply-To: <212921.patch.4a745ec066c3@nixpkgs.nixlore.dev>
References: <212921@nixpkgs.nixlore.dev> <212921.patch.4a745ec066c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212921#discussion_r1089551095
X-GitHub-Login: Shawn8901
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

```
error: Function called without required argument "libusb" at /home/shawn/.cache/nixpkgs-review/pr-212921/nixpkgs/pkgs/desktops/plasma-5/kinfocenter/default.nix:28, did you mean "librsb", "libusb1" or "ibus"?
```

I am receiving this error when building with nixkpgs-review. I assume that its should be `libusb1`? if i change it this way it at least builds fine
