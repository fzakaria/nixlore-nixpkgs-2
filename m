From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appflowy: init at 0.0.2
Date: Mon, 03 Jan 2022 18:00:56 +0000
Message-ID: <153333.rc777624601@nixpkgs.nixlore.dev>
In-Reply-To: <153333.patch.79e65cb57db2@nixpkgs.nixlore.dev>
References: <153333@nixpkgs.nixlore.dev> <153333.patch.79e65cb57db2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153333#discussion_r777624601
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/appflowy/default.nix b/pkgs/applications/office/appflowy/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, lib, fetchzip, autoPatchelfHook, makeWrapper, gtk3, openssl, copyDesktopItems, makeDesktopItem }:
> +{ stdenv, lib, fetchzip, autoPatchelfHook, makeWrapper, gtk3, openssl, copyDesktopItems, makeDesktopItem, xdg-user-dirs }:

I suggest put each attribute in a single line here. It helps in future diffs.
```suggestion
{ lib,
  stdenv,
  fetchzip,
  autoPatchelfHook,
  makeWrapper,
  gtk3,
  openssl,
  copyDesktopItems,
  makeDesktopItem,
  xdg-user-dirs 
}:
```
