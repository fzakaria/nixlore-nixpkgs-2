From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osu-lazer: 2021.1113.0 -> 2021.1225.0 && use buildDotnetModule
Date: Wed, 29 Dec 2021 18:15:07 +0000
Message-ID: <152260.rc776443445@nixpkgs.nixlore.dev>
In-Reply-To: <152260.patch.5dec1adbc16f@nixpkgs.nixlore.dev>
References: <152260@nixpkgs.nixlore.dev> <152260.patch.5dec1adbc16f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152260#discussion_r776443445
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/osu-lazer/default.nix b/pkgs/games/osu-lazer/default.nix
> @@ -1,111 +1,68 @@
> [...]
> -, dotnetCorePackages, dotnetPackages, cacert
> -, ffmpeg_4, alsa-lib, SDL2, lttng-ust, numactl, alsa-plugins
> +{ lib
> +, stdenvNoCC
> +, buildDotnetModule
> +, fetchFromGitHub
> +, makeDesktopItem
> +, copyDesktopItems

```suggestion
```
