From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mirage: 0.5.2 -> 0.6.4
Date: Wed, 09 Dec 2020 04:52:24 +0000
Message-ID: <99121.rc539004525@nixpkgs.nixlore.dev>
In-Reply-To: <99121.patch.8ca98c71cdca@nixpkgs.nixlore.dev>
References: <99121@nixpkgs.nixlore.dev> <99121.patch.8ca98c71cdca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99121#discussion_r539004525
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/mirage/default.nix b/pkgs/applications/networking/instant-messengers/mirage/default.nix
> @@ -1,7 +1,8 @@
> -{ lib, mkDerivation, fetchFromGitHub
> +{ lib, mkDerivation, fetchFromGitHub, stdenv
>  , qmake, pkgconfig, olm, wrapQtAppsHook
>  , qtbase, qtquickcontrols2, qtkeychain, qtmultimedia, qttools, qtgraphicaleffects
>  , python3Packages, pyotherside
> +, libXScrnSaver

```suggestion
, python3Packages, pyotherside, libXScrnSaver
```
