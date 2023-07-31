From: "betodealmeida" <betodealmeida@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] argotlunar: init at 2.1.0
Date: Mon, 31 Jul 2023 23:29:14 +0000
Message-ID: <246251.rc1279975741@nixpkgs.nixlore.dev>
In-Reply-To: <246251.rc1278643377@nixpkgs.nixlore.dev>
References: <246251@nixpkgs.nixlore.dev> <246251.rc1278643377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246251#discussion_r1279975741
X-GitHub-Login: betodealmeida
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/argotlunar/default.nix b/pkgs/applications/audio/argotlunar/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    pkgs.xorg.libXrandr
> +    pkgs.xorg.libXinerama
> +    pkgs.xorg.libxshmfence
> +    pkgs.xorg.libXext
> +    pkgs.xorg.libXcursor
> +  ];
> +
> +  configurePhase = ''

This might not be necessary. I was following documentation online (I think it was [this guide](https://nix-tutorial.gitlabpages.inria.fr/nix-tutorial/first-package.html)) and copied the example. Let me give it a try without this phase.
