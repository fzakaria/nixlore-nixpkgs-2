From: "GabrielDougherty" <GabrielDougherty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathgl: init at 8.0.1
Date: Sun, 05 Mar 2023 23:06:04 +0000
Message-ID: <219573.rc1125751921@nixpkgs.nixlore.dev>
In-Reply-To: <219573.rc1125735547@nixpkgs.nixlore.dev>
References: <219573@nixpkgs.nixlore.dev> <219573.rc1125735547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219573#discussion_r1125751921
X-GitHub-Login: GabrielDougherty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mathgl/default.nix b/pkgs/development/libraries/mathgl/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    libGL
> +  ];
> +
> +  meta = with lib; {
> +    description = "A library for scientific data visualization";
> +    homepage = "https://https://mathgl.sourceforge.net/";
> +    license = with licenses; [ gpl3 lgpl3 ];
> +    platforms = platforms.linux ++ platforms.windows;

Would you rather this say `platforms = platforms.linux;`? I am not aware of best practices here.
