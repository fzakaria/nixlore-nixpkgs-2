From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] connect-tunnel: init at 12.41.01005
Date: Tue, 12 Oct 2021 17:46:08 +0000
Message-ID: <141373.rc727362844@nixpkgs.nixlore.dev>
In-Reply-To: <141373.patch.491cd5487207@nixpkgs.nixlore.dev>
References: <141373@nixpkgs.nixlore.dev> <141373.patch.491cd5487207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141373#discussion_r727362844
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/connect-tunnel/default.nix b/pkgs/applications/networking/connect-tunnel/default.nix
> @@ -0,0 +1,92 @@
> +{ lib, stdenv, fetchurl, autoPatchelfHook, makeDesktopItem, makeWrapper, copyDesktopItems, jre }:
> +let altVersion = "12.4.1";

```suggestion
{ lib, stdenv, fetchurl, autoPatchelfHook, makeDesktopItem, makeWrapper, copyDesktopItems, jre }:
let
  altVersion = "12.4.1";
```
