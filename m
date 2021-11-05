From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] bespokesynth: 1.0 -> 1.1.0. Fixing issues with file loading
Date: Fri, 05 Nov 2021 10:07:09 +0000
Message-ID: <144708.rc743531177@nixpkgs.nixlore.dev>
In-Reply-To: <144708.patch.4ceb6608439a@nixpkgs.nixlore.dev>
References: <144708@nixpkgs.nixlore.dev> <144708.patch.4ceb6608439a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144708#discussion_r743531177
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bespokesynth/default.nix b/pkgs/applications/audio/bespokesynth/default.nix
> @@ -50,64 +29,57 @@ let
> [...]
>    buildInputs = [
> -    libX11 libXrandr libXinerama libXext libXcursor freetype libGL
> -    ncurses libusb1
> -    alsa-lib libjack2
> +    libX11 libXrandr libXinerama libXext libXcursor curl gtk3 webkitgtk
> +    freetype
> +    libGL
> +    # ncurses

If it's not needed, please remove it.

```suggestion
```
