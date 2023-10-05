From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/no-x-libs: fix build packages
Date: Thu, 05 Oct 2023 07:30:20 +0000
Message-ID: <258812.rc1346931179@nixpkgs.nixlore.dev>
In-Reply-To: <258812.rc1346574014@nixpkgs.nixlore.dev>
References: <258812@nixpkgs.nixlore.dev> <258812.rc1346574014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258812#discussion_r1346931179
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/3.x.nix b/pkgs/development/libraries/gtk/3.x.nix
> @@ -167,6 +167,7 @@ stdenv.mkDerivation (finalAttrs: {
>      "-Dtracker3=${lib.boolToString trackerSupport}"
>      "-Dbroadway_backend=${lib.boolToString broadwaySupport}"
>      "-Dx11_backend=${lib.boolToString x11Support}"
> +    "-Dwayland_backend=${lib.boolToString waylandSupport}"

Without this parameter a build error occurs.
