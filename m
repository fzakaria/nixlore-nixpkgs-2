From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] timg: init at v1.4.0
Date: Wed, 14 Apr 2021 07:34:40 +0000
Message-ID: <119394.rc613007128@nixpkgs.nixlore.dev>
In-Reply-To: <119394.patch.e53421e19564@nixpkgs.nixlore.dev>
References: <119394@nixpkgs.nixlore.dev> <119394.patch.e53421e19564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119394#discussion_r613007128
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/timg/default.nix b/pkgs/tools/graphics/timg/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    "-DWITH_VIDEO_DEVICE=On"
> +    "-DWITH_OPENSLIDE_SUPPORT=Off"  # https://openslide.org/ lib not yet in nix
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://timg.sh/";
> +    description = "A terminal image and video viewer";
> +    license = licenses.gpl2;

Please clarify if it's `gpl2Only` or `gpl2Plus`.
