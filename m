From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mcontrolcenter: init at 0.4.1
Date: Thu, 09 Nov 2023 14:45:12 +0000
Message-ID: <251816.rc1388110172@nixpkgs.nixlore.dev>
In-Reply-To: <251816.patch.78b494c6a154@nixpkgs.nixlore.dev>
References: <251816@nixpkgs.nixlore.dev> <251816.patch.78b494c6a154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251816#discussion_r1388110172
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/mcontrolcenter/derivation.nix b/pkgs/os-specific/linux/mcontrolcenter/derivation.nix
> @@ -0,0 +1,62 @@
> +{ pkgs, lib, stdenv, qtbase, wrapQtAppsHook, qttools, makeDesktopItem, copyDesktopItems, fetchFromGitHub }:

```suggestion
{ pkgs, lib, stdenv, qtbase, wrapQtAppsHook, qttools, makeDesktopItem, copyDesktopItems, fetchFromGitHub, cmake }:
```
