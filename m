From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] azuredatastudio: 1.17.1 -> 1.33.0
Date: Thu, 28 Oct 2021 16:16:16 +0000
Message-ID: <143078.rc738551803@nixpkgs.nixlore.dev>
In-Reply-To: <143078.patch.0e5f8f8503d4@nixpkgs.nixlore.dev>
References: <143078@nixpkgs.nixlore.dev> <143078.patch.0e5f8f8503d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143078#discussion_r738551803
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/azuredatastudio/default.nix b/pkgs/applications/misc/azuredatastudio/default.nix
> @@ -21,11 +25,11 @@
> [...]
>    pname = "azuredatastudio";
> -  version = "1.17.1";
> +  version = "1.32.0";
>  
>    src = fetchurl {
> -    url = "https://azuredatastudiobuilds.blob.core.windows.net/releases/${version}/azuredatastudio-linux-${version}.tar.gz";
> -    sha256 = "0px9n9vyjvyddca4x7d0zindd0dim7350vkjg5dd0506fm8dc38k";
> +    url = "https://azuredatastudio-update.azurewebsites.net/${version}/linux-x64/stable";

This should set name to have a nice file name instead of "stable".
