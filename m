From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] directoryListingUpdater: init; enlightenment.enlightenment: add update script
Date: Fri, 23 Sep 2022 14:08:03 +0000
Message-ID: <191369.rc978714954@nixpkgs.nixlore.dev>
In-Reply-To: <191369.patch.19a47178461e@nixpkgs.nixlore.dev>
References: <191369@nixpkgs.nixlore.dev> <191369.patch.19a47178461e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191369#discussion_r978714954
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -130,6 +130,8 @@ with pkgs;
>  
>    httpTwoLevelsUpdater = callPackage ../common-updater/http-two-levels-updater.nix { };
>  
> +  httpUpdater = callPackage ../common-updater/http-updater.nix { };

Maybe it could be called `directoryListingUpdater` :woman_shrugging:
