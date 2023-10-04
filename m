From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/no-x-libs: fix build packages
Date: Wed, 04 Oct 2023 23:18:56 +0000
Message-ID: <258812.rc1346574014@nixpkgs.nixlore.dev>
In-Reply-To: <258812.r1658629866@nixpkgs.nixlore.dev>
References: <258812@nixpkgs.nixlore.dev> <258812.r1658629866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258812#discussion_r1346574014
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/3.x.nix b/pkgs/development/libraries/gtk/3.x.nix
> @@ -167,6 +167,7 @@ stdenv.mkDerivation (finalAttrs: {
>      "-Dtracker3=${lib.boolToString trackerSupport}"
>      "-Dbroadway_backend=${lib.boolToString broadwaySupport}"
>      "-Dx11_backend=${lib.boolToString x11Support}"
> +    "-Dwayland_backend=${lib.boolToString waylandSupport}"

I think this is fine but I really don't know
