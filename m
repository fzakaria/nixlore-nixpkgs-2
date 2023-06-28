From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: gobject-introspection from buildInputs to nativeBuildInputs
Date: Wed, 28 Jun 2023 19:47:37 +0000
Message-ID: <239191.rc1245686210@nixpkgs.nixlore.dev>
In-Reply-To: <239191.rc1238464808@nixpkgs.nixlore.dev>
References: <239191@nixpkgs.nixlore.dev> <239191.rc1238464808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239191#discussion_r1245686210
X-GitHub-Login: jtojnar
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

I generally prefer explicit direct dependencies over propagation since it paints a clearer picture. But cjs is not my package so I will leave it up to its maintainers.
