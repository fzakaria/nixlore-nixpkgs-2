From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stlink: add withGUI option
Date: Sat, 22 May 2021 13:30:23 +0000
Message-ID: <124017.rc637404378@nixpkgs.nixlore.dev>
In-Reply-To: <124017.rc637403979@nixpkgs.nixlore.dev>
References: <124017@nixpkgs.nixlore.dev> <124017.rc637403979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124017#discussion_r637404378
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/stlink/default.nix b/pkgs/development/tools/misc/stlink/default.nix
> @@ -1,4 +1,13 @@
> [...]
> +, stdenv
> +, fetchFromGitHub
> +, cmake
> +, libusb1
> +, gtk3
> +, pkgconfig
> +, wrapGAppsHook
> +, withGUI ? false

```
withGUI = false;
/nix/store/1y8pw2m3mq387gk3yx2s77d5rpiqjvms-stlink-1.7.0	   87806040
withGUI = true;
/nix/store/jgn2i9v5h5xqj15hkfhrdc9hxbc969kp-stlink-1.7.0	  336654944
```
