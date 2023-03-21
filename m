From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aaaaxy: init at 1.3.372
Date: Tue, 21 Mar 2023 21:40:18 +0000
Message-ID: <220361.rc1144016055@nixpkgs.nixlore.dev>
In-Reply-To: <220361.rc1137536228@nixpkgs.nixlore.dev>
References: <220361@nixpkgs.nixlore.dev> <220361.rc1137536228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220361#discussion_r1144016055
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/aaaaxy/default.nix b/pkgs/games/aaaaxy/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +    alsa-lib
> +    libglvnd
> +    libX11 libXcursor libXext libXi libXinerama libXrandr
> +    libXxf86vm
> +  ];
> +
> +  nativeBuildInputs = [
> +    go-licenses

That sounds actually useful. I first thought this runs a license check on the software.
