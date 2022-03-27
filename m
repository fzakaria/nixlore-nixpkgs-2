From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qwt: 6.1 -> 6.2
Date: Sun, 27 Mar 2022 18:46:59 +0000
Message-ID: <165335.rc835946888@nixpkgs.nixlore.dev>
In-Reply-To: <165335.rc835764064@nixpkgs.nixlore.dev>
References: <165335@nixpkgs.nixlore.dev> <165335.rc835764064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165335#discussion_r835946888
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
> @@ -210,7 +210,9 @@ in (kdeFrameworks // plasmaMobileGear // plasma5 // plasma5.thirdParty // kdeGea
>  
>    quazip = callPackage ../development/libraries/quazip { };
>  
> -  qwt = callPackage ../development/libraries/qwt/6.nix { };
> +  qwt = callPackage ../development/libraries/qwt/default.nix { };
> +
> +  qwt6_1 = callPackage ../development/libraries/qwt/6_1.nix { };

If it is not used anywhere we can safely remove it.
