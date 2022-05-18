From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dotnet-sdk: 6.0.202 -> 6.0.300
Date: Wed, 18 May 2022 15:48:21 +0000
Message-ID: <173116.rc876064942@nixpkgs.nixlore.dev>
In-Reply-To: <173116.patch.bcbdfeb41567@nixpkgs.nixlore.dev>
References: <173116@nixpkgs.nixlore.dev> <173116.patch.bcbdfeb41567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173116#discussion_r876064942
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ArchiSteamFarm/updater.sh b/pkgs/applications/misc/ArchiSteamFarm/updater.sh
> @@ -14,7 +14,12 @@ if [[ "$new_version" == "$old_version" ]]; then
>  fi
>  
>  cd ../../../..
> -update-source-version ArchiSteamFarm "$new_version"
> +
> +nixpkgs_path=$(pwd)
> +echo $nixpkgs_path

```suggestion
```
