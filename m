From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] blender: Switch to OpenColorIO 2.x
Date: Sun, 20 Jun 2021 07:10:10 +0000
Message-ID: <127522.rc654889104@nixpkgs.nixlore.dev>
In-Reply-To: <127522.patch.4d367a278361@nixpkgs.nixlore.dev>
References: <127522@nixpkgs.nixlore.dev> <127522.patch.4d367a278361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127522#discussion_r654889104
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencolorio/default.nix b/pkgs/development/libraries/opencolorio/default.nix
> @@ -1,47 +1,28 @@
> [...]
> +  cmakeFlags = [ "-DOCIO_INSTALL_EXT_PACKAGES=NONE" ];
>  
>    meta = with lib; {
>      homepage = "https://opencolorio.org";
>      description = "A color management framework for visual effects and animation";
>      license = licenses.bsd3;
> -    maintainers = [ maintainers.goibhniu ];
> +    maintainers = [ maintainers.rytone ];

@cillianderoiste, do you want to maintain the 2.x version of this derivation as well?
