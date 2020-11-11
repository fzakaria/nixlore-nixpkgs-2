From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] darwin (Big Sur): tbd based stdenv
Date: Wed, 11 Nov 2020 17:58:23 +0000
Message-ID: <98541.rc521540055@nixpkgs.nixlore.dev>
In-Reply-To: <98541.patch.f6c54e8f08b3@nixpkgs.nixlore.dev>
References: <98541@nixpkgs.nixlore.dev> <98541.patch.f6c54e8f08b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98541#discussion_r521540055
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.12/default.nix b/pkgs/development/libraries/qt-5/5.12/default.nix
> @@ -72,6 +72,10 @@ let
>          # See https://github.com/NixOS/nixpkgs/issues/52457
>          ./qtbase.patch.d/0014-qtbase-pkg-config.patch
>  
> +        # Patch framework detection to support X.framework/X.tbd,
> +        # extending the current support for X.framework/X.
> +        ./qtbase.patch.d/0015-qtbase-tbd-frameworks.patch

This patch needs to be ported to every version of Qt in Nixpkgs.
