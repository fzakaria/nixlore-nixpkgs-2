From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotify-qt: init at v3.5
Date: Thu, 01 Apr 2021 16:08:09 +0000
Message-ID: <118261.rc605777475@nixpkgs.nixlore.dev>
In-Reply-To: <118261.patch.3a15e9609c9e@nixpkgs.nixlore.dev>
References: <118261@nixpkgs.nixlore.dev> <118261.patch.3a15e9609c9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118261#discussion_r605777475
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotify-qt/default.nix b/pkgs/applications/audio/spotify-qt/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  wrapQtAppsHook,
> +  lib,
> +  cmake,
> +  mkDerivation,
> +  libxcb,
> +  qtbase,
> +  qtsvg
> +}:

```suggestion
{ fetchFromGitHub
, wrapQtAppsHook
, lib
, cmake
, mkDerivation
, libxcb
, qtbase
, qtsvg
}:
```
