From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: gobject-introspection from buildInputs to nativeBuildInputs
Date: Fri, 23 Jun 2023 10:18:29 +0000
Message-ID: <239191.rc1239645136@nixpkgs.nixlore.dev>
In-Reply-To: <239191.rc1238464808@nixpkgs.nixlore.dev>
References: <239191@nixpkgs.nixlore.dev> <239191.rc1238464808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239191#discussion_r1239645136
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cjs/default.nix b/pkgs/desktops/cinnamon/cjs/default.nix
> @@ -33,10 +33,10 @@ stdenv.mkDerivation rec {
>      pkg-config
>      which # for locale detection
>      libxml2 # for xml-stripblanks
> +    gobject-introspection
>    ];
>  
>    buildInputs = [
> -    gobject-introspection

added mesonEmulatorHook and confirmed it now it fails with g-ir-scanner
