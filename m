From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu-{ea,mainline}: {2557,953} -> {2690,992}
Date: Thu, 24 Mar 2022 14:26:55 +0000
Message-ID: <165472.rc834368962@nixpkgs.nixlore.dev>
In-Reply-To: <165472.patch.51a498e71937@nixpkgs.nixlore.dev>
References: <165472@nixpkgs.nixlore.dev> <165472.patch.51a498e71937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165472#discussion_r834368962
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/yuzu/generic.nix b/pkgs/applications/emulators/yuzu/generic.nix
> @@ -0,0 +1,156 @@
> [...]
> +    glslang
> +    boost
> +    catch2
> +    fmt_8
> +    SDL2
> +    udev
> +    libusb1
> +    ffmpeg

Is there a reason this list (and `nativeBuildInputs`) is sorted like this (and not alphabetically)? Previously it was sorted thematically with similar packages on one line, but now that it is on multiple lines this makes this harder to see and it will probably get ignored over time.
