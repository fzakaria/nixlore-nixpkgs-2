From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samplebrain: init at 0.18.5
Date: Sun, 25 Sep 2022 14:06:25 +0000
Message-ID: <192883.rc979411813@nixpkgs.nixlore.dev>
In-Reply-To: <192883.patch.bc6bea7274ba@nixpkgs.nixlore.dev>
References: <192883@nixpkgs.nixlore.dev> <192883.patch.bc6bea7274ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192883#discussion_r979411813
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/samplebrain/default.nix b/pkgs/applications/audio/samplebrain/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  libsndfile,
> +  makeDesktopItem,
> +  mkDerivation,
> +  portaudio,
> +  qmake,
> +  qtbase,
> +  wrapQtAppsHook,
> +}:

```suggestion
{ lib
, fetchFromGitLab
, fftw
, liblo
, libsndfile
, makeDesktopItem
, portaudio
, qmake
, qtbase
, wrapQtAppsHook
}:

```
