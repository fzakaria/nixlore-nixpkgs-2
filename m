From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] qt512: 5.12.7 -> 5.12.9
Date: Mon, 28 Dec 2020 11:18:39 +0000
Message-ID: <107483.rc549311359@nixpkgs.nixlore.dev>
In-Reply-To: <107483.patch.6d13b4c5ec86@nixpkgs.nixlore.dev>
References: <107483@nixpkgs.nixlore.dev> <107483.patch.6d13b4c5ec86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107483#discussion_r549311359
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
> @@ -8,7 +8,7 @@ top-level attribute to `top-level/all-packages.nix`.
>  
>  1. Update the URL in `pkgs/development/libraries/qt-5/$VERSION/fetch.sh`.
>  2. From the top of the Nixpkgs tree, run
> -   `./maintainers/scripts/fetch-kde-qt.sh > pkgs/development/libraries/qt-5/$VERSION/srcs.nix`.
> +   `./maintainers/scripts/fetch-kde-qt.sh pkgs/development/libraries/qt-5/$VERSION/srcs.nix`.

```suggestion
   `./maintainers/scripts/fetch-kde-qt.sh pkgs/development/libraries/qt-5/$VERSION`.
```
