From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ubootOdroidN2: init
Date: Tue, 25 Jul 2023 12:15:39 +0000
Message-ID: <245100.rc1273442391@nixpkgs.nixlore.dev>
In-Reply-To: <245100.rc1272792524@nixpkgs.nixlore.dev>
References: <245100@nixpkgs.nixlore.dev> <245100.rc1272792524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245100#discussion_r1273442391
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -126,6 +126,48 @@ let
> [...]
> +      owner = "LibreELEC";
> +      repo = "amlogic-boot-fip";
> +      rev = "4369a138ca24c5ab932b8cbd1af4504570b709df";
> +      sha256 = "sha256-mGRUwdh3nW4gBwWIYHJGjzkezHxABwcwk/1gVRis7Tc=";
> +      meta.license = lib.licenses.unfreeRedistributableFirmware;
> +    };
> +  in
> +  assert stdenv.buildPlatform.system == "x86_64-linux"; # aml_encrypt_g12b is a x86_64 binary

Done :)
Do you want me to add someone else as the meson64-tools package maintainer? It's now an updated version of the  package from tow-boot.
