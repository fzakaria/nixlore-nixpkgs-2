From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flutter: add darwin support
Date: Wed, 05 Jul 2023 11:24:06 +0000
Message-ID: <210067.rc1252964613@nixpkgs.nixlore.dev>
In-Reply-To: <210067.patch.77702747e7f2@nixpkgs.nixlore.dev>
References: <210067@nixpkgs.nixlore.dev> <210067.patch.77702747e7f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210067#discussion_r1252964613
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
> @@ -18,6 +20,8 @@ let
>        outputs = [ "out" "cache" ];
>  
>        buildInputs = [ git ];
> +      nativeBuildInputs = [ unzip ]
> +        ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.DarwinTools ];

Sorry, I'm new to Nix on macOS. What is `DarwinTools` used for?
