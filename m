From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dolphin-emu: remove stable, 5.0-17995 -> 5.0-18498
Date: Sun, 12 Feb 2023 17:49:53 +0000
Message-ID: <216019.rc1103847302@nixpkgs.nixlore.dev>
In-Reply-To: <216019.patch.4535a5aa3565@nixpkgs.nixlore.dev>
References: <216019@nixpkgs.nixlore.dev> <216019.patch.4535a5aa3565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216019#discussion_r1103847302
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/dolphin-emu/default.nix b/pkgs/applications/emulators/dolphin-emu/default.nix
> @@ -1,126 +1,191 @@
> [...]
> -    libpthreadstubs
> -    libXrandr
> -    libXext
> -    readline
> -    openal
> +    fmt_8
> +    hidapi
>      libevdev

This is a duplicate from the Linux-only section and prevents evaluation on Darwin where `libevdev` is unsupported.
