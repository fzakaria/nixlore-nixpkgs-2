From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.sdk_5_0: 5.0.200 -> 5.0.202 and fix build failure of `osu-lazer` and `ryujinx`
Date: Wed, 14 Apr 2021 21:09:53 +0000
Message-ID: <119456.rc613589060@nixpkgs.nixlore.dev>
In-Reply-To: <119456.patch.939dc2da3526@nixpkgs.nixlore.dev>
References: <119456@nixpkgs.nixlore.dev> <119456.patch.939dc2da3526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119456#discussion_r613589060
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/osu-lazer/update.sh b/pkgs/games/osu-lazer/update.sh
> @@ -1,8 +1,14 @@
> -#!/usr/bin/env nix-shell
> -#!nix-shell -i bash -p curl jq common-updater-scripts dotnet-sdk_5
> +#!/usr/bin/env bash

Please revert this.
