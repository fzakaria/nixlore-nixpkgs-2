From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kde/gear: 22.08.0 -> 22.08.1
Date: Mon, 12 Sep 2022 16:24:39 +0000
Message-ID: <190334.rc968621482@nixpkgs.nixlore.dev>
In-Reply-To: <190334.rc968531418@nixpkgs.nixlore.dev>
References: <190334@nixpkgs.nixlore.dev> <190334.rc968531418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190334#discussion_r968621482
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/srcs.nix b/pkgs/applications/kde/srcs.nix
> @@ -4,1867 +4,1867 @@
>  
>  {
>    akonadi = {
> -    version = "22.08.0";
> +    version = "22.08.1";
>      src = fetchurl {
> -      url = "${mirror}/stable/release-service/22.08.0/src/akonadi-22.08.0.tar.xz";

This is auto-generated. The update process consists in bumping the version in `pkgs/applications/kde/fetch.sh`, then running `./maintainers/scripts/fetch-kde-qt.sh pkgs/applications/kde` from the nixpkgs fork root.
