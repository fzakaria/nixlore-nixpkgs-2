From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] darwin (Big Sur): tbd based stdenv
Date: Thu, 12 Nov 2020 07:59:09 +0000
Message-ID: <98541.rc521902126@nixpkgs.nixlore.dev>
In-Reply-To: <98541.rc521540055@nixpkgs.nixlore.dev>
References: <98541@nixpkgs.nixlore.dev> <98541.rc521540055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98541#discussion_r521902126
X-GitHub-Login: thefloweringash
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

It applies trivially to the other version, so I've copied it over and added it to the patch lists. However neither qt514.qtbase nor qt515.qtbase currently build on master, so I can't test this.
