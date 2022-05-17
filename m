From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libsForQt5.mauiPackages: init at 2.1.2
Date: Tue, 17 May 2022 02:54:21 +0000
Message-ID: <173337.rc874315106@nixpkgs.nixlore.dev>
In-Reply-To: <173337.rc874295280@nixpkgs.nixlore.dev>
References: <173337@nixpkgs.nixlore.dev> <173337.rc874295280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173337#discussion_r874315106
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
> @@ -51,9 +51,17 @@ let
>      };
>    in (lib.makeOverridable mkPlamoGear attrs);
>  
> -in (kdeFrameworks // plasmaMobileGear // plasma5 // plasma5.thirdParty // kdeGear // qt5 // {
> +  mauiPackages = let

Together. They are all on version 2.1.2 right now.
