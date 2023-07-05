From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lomiri.deviceinfo: init at 0.2.0
Date: Wed, 05 Jul 2023 12:28:39 +0000
Message-ID: <241265.rc1253035383@nixpkgs.nixlore.dev>
In-Reply-To: <241265.rc1253033868@nixpkgs.nixlore.dev>
References: <241265@nixpkgs.nixlore.dev> <241265.rc1253033868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241265#discussion_r1253035383
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/development/deviceinfo/default.nix b/pkgs/desktops/lomiri/development/deviceinfo/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    cmake-extras

If it's in `nativeBuildInputs`, then it won't get picked up by CMake with `strictDeps`.
