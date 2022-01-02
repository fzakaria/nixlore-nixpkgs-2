From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libadwaita 1.0.1, pangomm 2.50.0
Date: Sun, 02 Jan 2022 19:09:15 +0000
Message-ID: <153235.rc777244266@nixpkgs.nixlore.dev>
In-Reply-To: <153235@nixpkgs.nixlore.dev>
References: <153235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153235#discussion_r777244266
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16942,7 +16942,7 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) ApplicationServices;
>    };
>  
> -  pangomm_2_48 = callPackage ../development/libraries/pangomm/2.48.nix {
> +  pangomm_2_50 = callPackage ../development/libraries/pangomm/2.50.nix {

This should still be 2_48 since the package name refers to ABI version: https://gitlab.gnome.org/GNOME/pangomm/-/blob/cd00ba55a53b71a41fb566827db8b7d7c28c36b6/meson.build#L13
