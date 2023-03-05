From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathgl: init at 8.0.1
Date: Sun, 05 Mar 2023 21:14:59 +0000
Message-ID: <219573.rc1125735547@nixpkgs.nixlore.dev>
In-Reply-To: <219573.patch.e733063e6d17@nixpkgs.nixlore.dev>
References: <219573@nixpkgs.nixlore.dev> <219573.patch.e733063e6d17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219573#discussion_r1125735547
X-GitHub-Login: SuperSandro2000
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

Did you try building it for windows?
