From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Microsoft Intune
Date: Tue, 25 Apr 2023 08:52:24 +0000
Message-ID: <221628.rc1176211700@nixpkgs.nixlore.dev>
In-Reply-To: <221628@nixpkgs.nixlore.dev>
References: <221628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221628#discussion_r1176211700
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/msalsdk-dbusclient/update.sh b/pkgs/development/libraries/msalsdk-dbusclient/update.sh
> @@ -0,0 +1,28 @@
> +#! /usr/bin/env nix-shell
> +#! nix-shell -i bash -p curl gzip dpkg common-updater-scripts
> +
> +# To update: ./update.sh > default.nix

Update scripts should update the package by just expecting the script
