From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mumble: replace python and qt514 with python3 and qt5
Date: Tue, 26 Jan 2021 07:42:04 +0000
Message-ID: <110746.rc564302575@nixpkgs.nixlore.dev>
In-Reply-To: <110746.rc563630309@nixpkgs.nixlore.dev>
References: <110746@nixpkgs.nixlore.dev> <110746.rc563630309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110746#discussion_r564302575
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
> @@ -25,7 +25,7 @@ let
>      patches = (source.patches or [])
>        ++ [ ./fix-rnnoise-argument.patch ];
>  
> -    nativeBuildInputs = [ pkg-config python qt5.qmake ]
> +    nativeBuildInputs = [ pkg-config python3 qt5.qmake ]

In all-packages.nix mumble and murmur use callPackages but there is no libsForQt5.callPackages.
