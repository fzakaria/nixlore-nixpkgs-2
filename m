From: "iAmMrinal0" <iAmMrinal0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authy: init at 1.8.3
Date: Wed, 17 Feb 2021 03:52:24 +0000
Message-ID: <113307.rc577306850@nixpkgs.nixlore.dev>
In-Reply-To: <113307.rc577241804@nixpkgs.nixlore.dev>
References: <113307@nixpkgs.nixlore.dev> <113307.rc577241804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113307#discussion_r577306850
X-GitHub-Login: iAmMrinal0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/authy/default.nix b/pkgs/applications/misc/authy/default.nix
> @@ -0,0 +1,119 @@
> [...]
> +    xorg.libXrender
> +    xorg.libXtst
> +    xorg.libxcb
> +  ];
> +
> +in
> +
> +stdenv.mkDerivation {

I remember reading over on NixOS Discourse that using `rec` is an anti-pattern and there's also [Nix.dev](https://nix.dev/anti-patterns/language.html#rec-expression) which suggests this. Is using `rec` better in some way?
