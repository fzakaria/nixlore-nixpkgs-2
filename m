From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] qt512: 5.12.7 -> 5.12.9
Date: Mon, 28 Dec 2020 17:51:58 +0000
Message-ID: <107483.rc549431625@nixpkgs.nixlore.dev>
In-Reply-To: <107483.rc549311189@nixpkgs.nixlore.dev>
References: <107483@nixpkgs.nixlore.dev> <107483.rc549311189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107483#discussion_r549431625
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.12/default.nix b/pkgs/development/libraries/qt-5/5.12/default.nix
> @@ -8,7 +8,7 @@ top-level attribute to `top-level/all-packages.nix`.
>  
>  1. Update the URL in `pkgs/development/libraries/qt-5/$VERSION/fetch.sh`.
>  2. From the top of the Nixpkgs tree, run
> -   `./maintainers/scripts/fetch-kde-qt.sh > pkgs/development/libraries/qt-5/$VERSION/srcs.nix`.
> +   `./maintainers/scripts/fetch-kde-qt.sh pkgs/development/libraries/qt-5/$VERSION/fetch.sh`.

Oh I misinterpreted the shell script. This works as well and looks better :).
