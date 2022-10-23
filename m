From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ArchiSteamFarm: 5.2.8.3 -> 5.3.1.2
Date: Sun, 23 Oct 2022 17:32:46 +0000
Message-ID: <196057.rc1002743739@nixpkgs.nixlore.dev>
In-Reply-To: <196057.patch.b38799bbb4b7@nixpkgs.nixlore.dev>
References: <196057@nixpkgs.nixlore.dev> <196057.patch.b38799bbb4b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196057#discussion_r1002743739
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ArchiSteamFarm/update.sh b/pkgs/applications/misc/ArchiSteamFarm/update.sh
> @@ -1,10 +1,8 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell -I nixpkgs=../../../.. -i bash -p curl gnused jq common-updater-scripts
> +#!nix-shell -i bash -p curl gnused jq common-updater-scripts
>  set -euo pipefail
>  cd "$(dirname "${BASH_SOURCE[0]}")"
>  
> -deps_file="$(realpath ./deps.nix)"

Why was this removed? The call to the nuget deps generation script below is broken now.
