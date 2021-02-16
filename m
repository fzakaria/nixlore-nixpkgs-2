From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ryujinx: 1.0.6574 -> 1.0.6659
Date: Tue, 16 Feb 2021 23:26:47 +0000
Message-ID: <113341.rc577210457@nixpkgs.nixlore.dev>
In-Reply-To: <113341.patch.f4c721ea50d1@nixpkgs.nixlore.dev>
References: <113341@nixpkgs.nixlore.dev> <113341.patch.f4c721ea50d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113341#discussion_r577210457
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/ryujinx/updater.sh b/pkgs/misc/emulators/ryujinx/updater.sh
> @@ -1,10 +1,33 @@
> -#!/usr/bin/env nix-shell
> -#!nix-shell -i bash -p curl jq common-updater-scripts dotnet-sdk_5
> +#! /usr/bin/env nix-shell
> +#! nix-shell -i bash -p common-updater-scripts nix-prefetch-git jq dotnet-sdk_5

grep and gnused are missing.
