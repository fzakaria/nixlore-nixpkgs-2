From: "hjones2199" <hjones2199@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] indlib: 1.8.9 -> 1.9.0
Date: Sat, 24 Apr 2021 14:36:55 +0000
Message-ID: <120459.rc619667496@nixpkgs.nixlore.dev>
In-Reply-To: <120459.rc619533720@nixpkgs.nixlore.dev>
References: <120459@nixpkgs.nixlore.dev> <120459.rc619533720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120459#discussion_r619667496
X-GitHub-Login: hjones2199
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15052,7 +15052,6 @@ in
>    indicator-application-gtk3 = callPackage ../development/libraries/indicator-application/gtk3.nix { };
>  
>    indilib = callPackage ../development/libraries/science/astronomy/indilib { };
> -  indi-3rdparty = callPackage ../development/libraries/science/astronomy/indilib/indi-3rdparty.nix { };

I don't think so. indi-3rdparty is only useful in the context of being wrapped into an environment with indilib, a use-case covered by indi-full. Same goes for indi-firmware.
