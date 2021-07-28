From: "VergeDX" <VergeDX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtscrcpy: init at 1.7.0
Date: Wed, 28 Jul 2021 09:30:13 +0000
Message-ID: <131674.rc678134884@nixpkgs.nixlore.dev>
In-Reply-To: <131674.rc678046902@nixpkgs.nixlore.dev>
References: <131674@nixpkgs.nixlore.dev> <131674.rc678046902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131674#discussion_r678134884
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/qtscrcpy/default.nix b/pkgs/misc/qtscrcpy/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    owner = "barry-ran";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-2d7AIUra7Uc/N0Ako8JYo07GUTPNgorxl2hmeDJOGPU=";
> +  };
> +
> +  nativeBuildInputs = [ cmake libsForQt5.wrapQtAppsHook copyDesktopItems ];
> +  buildInputs = with libsForQt5.qt5 ;[ qttools.dev qtx11extras.dev ];

I use the [nix-index](https://github.com/bennofs/nix-index) to find required headers in which packages, I will try without dev.
