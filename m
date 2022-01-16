From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cubiomes-viewer: init at 1.12.1
Date: Sun, 16 Jan 2022 14:25:01 +0000
Message-ID: <152918.rc785448717@nixpkgs.nixlore.dev>
In-Reply-To: <152918.patch.66370f4f12a3@nixpkgs.nixlore.dev>
References: <152918@nixpkgs.nixlore.dev> <152918.patch.66370f4f12a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152918#discussion_r785448717
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cubiomes-viewer/default.nix b/pkgs/applications/misc/cubiomes-viewer/default.nix
> @@ -0,0 +1,67 @@
> +{
> +  lib, stdenv
> +, fetchFromGitHub
> +, qmake, qtbase, wrapQtAppsHook
> +, makeDesktopItem, copyDesktopItems
> +}:

```suggestion
{ lib
, stdenv
, fetchFromGitHub
, qtbase
, qmake
, wrapQtAppsHook
, copyDesktopItems
, makeDesktopItem
}:
```
nit: should each be on their own line, in order of usage except for lib which always goes first
