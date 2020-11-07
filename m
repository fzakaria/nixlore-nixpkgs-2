From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Reorganize windowmaker dockapps
Date: Sat, 07 Nov 2020 03:23:21 +0000
Message-ID: <103050.rc519088706@nixpkgs.nixlore.dev>
In-Reply-To: <103050.patch.7a7b4b49d594@nixpkgs.nixlore.dev>
References: <103050@nixpkgs.nixlore.dev> <103050.patch.7a7b4b49d594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103050#discussion_r519088706
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/windowmaker/dockapps/AlsaMixer-app.nix b/pkgs/applications/window-managers/windowmaker/dockapps/AlsaMixer-app.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, dockapps-sources, pkgconfig, libX11, libXpm, libXext, alsaLib }:

```suggestion
{ stdenv, dockapps-sources, pkg-config, libX11, libXpm, libXext, alsaLib }:
```
