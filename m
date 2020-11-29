From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] azuredatastudio: 1.17.1 -> 1.20.0
Date: Sun, 29 Nov 2020 02:46:44 +0000
Message-ID: <93292.rc532133904@nixpkgs.nixlore.dev>
In-Reply-To: <93292.patch.b93241d40864@nixpkgs.nixlore.dev>
References: <93292@nixpkgs.nixlore.dev> <93292.patch.b93241d40864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93292#discussion_r532133904
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/azuredatastudio/default.nix b/pkgs/applications/misc/azuredatastudio/default.nix
> @@ -21,11 +21,11 @@
> [...]
>    pname = "azuredatastudio";
> -  version = "1.17.1";
> +  version = "1.20.0";
>  
>    src = fetchurl {
> -    url = "https://azuredatastudiobuilds.blob.core.windows.net/releases/${version}/azuredatastudio-linux-${version}.tar.gz";
> -    sha256 = "0px9n9vyjvyddca4x7d0zindd0dim7350vkjg5dd0506fm8dc38k";
> +    url = "https://sqlopsbuilds.azureedge.net/stable/cfbadd1eaef2dfa1fd643009c572137c704f1009/azuredatastudio-linux-${version}.tar.gz";

Is there a stable url which we could use?
