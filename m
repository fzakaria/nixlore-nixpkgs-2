From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdwarf: use latest version by default
Date: Mon, 10 Oct 2022 06:38:04 +0000
Message-ID: <195052.rc990948832@nixpkgs.nixlore.dev>
In-Reply-To: <195052.rc990846253@nixpkgs.nixlore.dev>
References: <195052@nixpkgs.nixlore.dev> <195052.rc990846253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195052#discussion_r990948832
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19690,7 +19690,7 @@ with pkgs;
>  
>    libdwarf = callPackage ../development/libraries/libdwarf { };
>    dwarfdump = libdwarf.bin;
> -  libdwarf_0_4 = callPackage ../development/libraries/libdwarf/0.4.nix { };
> +  libdwarf_20210528 = callPackage ../development/libraries/libdwarf/20210528.nix { };

Duly noted for next time, in this case it is unlikely to be an issue. This is a legacy version (so it will not be updated) that we only need for a (broken) package.
