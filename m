From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whalebird: 4.5.4 -> 4.6.0, add aarch64 support
Date: Sat, 18 Jun 2022 18:10:30 +0000
Message-ID: <176476.rc901002295@nixpkgs.nixlore.dev>
In-Reply-To: <176476.patch.b5ad148a637e@nixpkgs.nixlore.dev>
References: <176476@nixpkgs.nixlore.dev> <176476.patch.b5ad148a637e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176476#discussion_r901002295
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/whalebird/default.nix b/pkgs/applications/misc/whalebird/default.nix
> @@ -1,28 +1,48 @@
> -{ lib, stdenv, fetchurl, dpkg, autoPatchelfHook, makeWrapper, electron
> +{ lib, stdenv, fetchurl, autoPatchelfHook, makeDesktopItem, makeWrapper, electron

```suggestion
{ lib, stdenv, fetchurl, autoPatchelfHook, makeDesktopItem, copyDesktopItems, makeWrapper, electron
```

This is to add the desktop items to the package.
