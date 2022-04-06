From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ryujinx: 1.1.77 -> 1.1.91
Date: Wed, 06 Apr 2022 15:47:10 +0000
Message-ID: <165756.rc844108353@nixpkgs.nixlore.dev>
In-Reply-To: <165756.rc836444523@nixpkgs.nixlore.dev>
References: <165756@nixpkgs.nixlore.dev> <165756.rc836444523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165756#discussion_r844108353
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/ryujinx/updater.sh b/pkgs/applications/emulators/ryujinx/updater.sh
> @@ -1,33 +1,60 @@
>  #! /usr/bin/env nix-shell
> -#! nix-shell -i bash -p coreutils gnused curl common-updater-scripts nuget-to-nix nix-prefetch-git jq dotnet-sdk_6
> +#! nix-shell -I nixpkgs=./. -i bash -p coreutils gnused curl common-updater-scripts nuget-to-nix nix-prefetch-git jq dotnet-sdk_6

Ah, makes sense :+1:
