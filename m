From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ChowCentaur: init at 1.4.0
Date: Mon, 20 Sep 2021 19:15:34 +0000
Message-ID: <136761.rc712445140@nixpkgs.nixlore.dev>
In-Reply-To: <136761.patch.308a806d9a2e@nixpkgs.nixlore.dev>
References: <136761@nixpkgs.nixlore.dev> <136761.patch.308a806d9a2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136761#discussion_r712445140
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ChowCentaur/default.nix b/pkgs/applications/audio/ChowCentaur/default.nix
> @@ -0,0 +1,41 @@
> +{ stdenv, lib, fetchFromGitHub, cmake, pkg-config, cairo, libxkbcommon, xcbutilcursor, xcbutilkeysyms, xcbutil, libXrandr, libXinerama, libXcursor, alsa-lib, libjack2 ,lv2, gcc-unwrapped
> +}:

```suggestion
{ stdenv
, lib
, fetchFromGitHub
, cmake
, pkg-config
, cairo
, libxkbcommon
, xcbutilcursor
, xcbutilkeysyms
, xcbutil
, libXrandr
, libXinerama
, libXcursor
, alsa-lib
, libjack2
, lv2
, gcc-unwrapped
}:
```
