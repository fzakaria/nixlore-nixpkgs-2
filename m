From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qlandkartegt: remove
Date: Wed, 03 May 2023 19:58:47 +0000
Message-ID: <226652.rc1184195881@nixpkgs.nixlore.dev>
In-Reply-To: <226652.rc1174720596@nixpkgs.nixlore.dev>
References: <226652@nixpkgs.nixlore.dev> <226652.rc1174720596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226652#discussion_r1184195881
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -536,6 +536,7 @@ mapAliases ({
>    g4py = python3Packages.geant4; # Added 2020-06-06
>    gaia = throw "gaia has been removed because it seems abandoned upstream and uses no longer supported dependencies"; # Added 2020-06-06
>    gammy = throw "'gammy' is deprecated upstream and has been replaced by 'gummy'"; # Added 2022-09-03
> +  garmindev = "'garmindev' has been removed from nixpkgs, as it was broken and unmaintained"; # Added 2023-04-17

Thanks, fixed!
