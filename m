From: "musfay" <musfay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtscrcpy: init at 1.7.0
Date: Wed, 28 Jul 2021 07:38:20 +0000
Message-ID: <131674.rc678052005@nixpkgs.nixlore.dev>
In-Reply-To: <131674.patch.d896f0d8e02d@nixpkgs.nixlore.dev>
References: <131674@nixpkgs.nixlore.dev> <131674.patch.d896f0d8e02d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131674#discussion_r678052005
X-GitHub-Login: musfay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/qtscrcpy/default.nix b/pkgs/misc/qtscrcpy/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +, fetchFromGitHub
> +, cmake
> +, libsForQt5
> +, copyDesktopItems
> +, android-tools
> +, makeDesktopItem
> +, lib
> +}:

```suggestion
{ stdenv
, fetchFromGitHub
, makeWrapper
, wrapQtAppsHook
, cmake
, pkg-config
, qttools
, qtx11extras
, ffmpeg
, copyDesktopItems
, android-tools
, makeDesktopItem
, lib
}:
```
