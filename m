From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] parsec-bin: update runtime dependencies
Date: Tue, 29 Aug 2023 19:00:23 +0000
Message-ID: <248744.rc1309241256@nixpkgs.nixlore.dev>
In-Reply-To: <248744.patch.3b8331a9986b@nixpkgs.nixlore.dev>
References: <248744@nixpkgs.nixlore.dev> <248744.patch.3b8331a9986b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248744#discussion_r1309241256
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30488,10 +30486,10 @@ with pkgs;
> [...]
>    bitwig-studio3 =  callPackage ../applications/audio/bitwig-studio/bitwig-studio3.nix { };
>    bitwig-studio4 =  callPackage ../applications/audio/bitwig-studio/bitwig-studio4.nix {
> -    libjpeg = libjpeg.override { enableJpeg8 = true; };
> +    libjpeg = libjpeg8;
>    };
>    bitwig-studio5 =  callPackage ../applications/audio/bitwig-studio/bitwig-studio5.nix {
> -    libjpeg = libjpeg.override { enableJpeg8 = true; };
> +    libjpeg = libjpeg8;

Nit: I usually prefer packages to depend on the version inside the package definition's function args.
