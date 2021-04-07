From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: Add a "bin" and "dev" output
Date: Wed, 07 Apr 2021 21:30:54 +0000
Message-ID: <118406.rc609082685@nixpkgs.nixlore.dev>
In-Reply-To: <118406.rc606666279@nixpkgs.nixlore.dev>
References: <118406@nixpkgs.nixlore.dev> <118406.rc606666279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118406#discussion_r609082685
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17687,6 +17687,7 @@ in
>    wavpack = callPackage ../development/libraries/wavpack { };
>  
>    wayland = callPackage ../development/libraries/wayland { };
> +  wayland-scanner = wayland.bin;

I think this is fine and it should make it easier to port packages to darwin.
