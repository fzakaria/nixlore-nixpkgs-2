From: "aacebedo" <aacebedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-music: use system electron
Date: Sat, 14 Oct 2023 06:29:07 +0000
Message-ID: <260995.rc1359201620@nixpkgs.nixlore.dev>
In-Reply-To: <260995.patch.1451ba6dfe08@nixpkgs.nixlore.dev>
References: <260995@nixpkgs.nixlore.dev> <260995.patch.1451ba6dfe08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260995#discussion_r1359201620
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/youtube-music/default.nix b/pkgs/applications/audio/youtube-music/default.nix
> @@ -1,44 +1,86 @@
> -{ lib, fetchurl, appimageTools, makeWrapper }:
> +{ lib
> +, fetchFromGitHub
> +, buildNpmPackage
> +, makeWrapper
> +, electron_25
> +, python3
> +, copyDesktopItems

```suggestion
, copyDesktopItems
, makeDesktopItem
```
