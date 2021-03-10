From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] treewide (darwin): fix or enable darwin build for many packages (4)
Date: Wed, 10 Mar 2021 19:37:30 +0000
Message-ID: <115756.rc591816389@nixpkgs.nixlore.dev>
In-Reply-To: <115756.patch.03ec81f41fde@nixpkgs.nixlore.dev>
References: <115756@nixpkgs.nixlore.dev> <115756.patch.03ec81f41fde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115756#discussion_r591816389
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/udpt/default.nix b/pkgs/servers/udpt/default.nix
> @@ -21,7 +21,6 @@ rustPlatform.buildRustPackage rec {
>      description = "A lightweight UDP torrent tracker";
>      homepage = "https://naim94a.github.io/udpt";
>      license = lib.licenses.gpl3;
> -    platforms = lib.platforms.linux;

I think we should set this to platforms.all instead.
