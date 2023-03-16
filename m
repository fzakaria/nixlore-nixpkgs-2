From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aaaaxy: init at 1.3.372
Date: Thu, 16 Mar 2023 00:46:56 +0000
Message-ID: <220361.rc1137959410@nixpkgs.nixlore.dev>
In-Reply-To: <220361.rc1137536228@nixpkgs.nixlore.dev>
References: <220361@nixpkgs.nixlore.dev> <220361.rc1137536228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220361#discussion_r1137959410
X-GitHub-Login: Luflosi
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

I don't want to patch it out. The in-game credits contain a list of software licenses. If I patch out everything that requires the `go-licenses` program, the credits will not show the licenses anymore. It feels wrong to modify the game in this way.
