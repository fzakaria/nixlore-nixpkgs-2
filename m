From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtscrcpy: init at 1.7.0
Date: Wed, 28 Jul 2021 11:21:47 +0000
Message-ID: <131674.rc678209606@nixpkgs.nixlore.dev>
In-Reply-To: <131674.patch.d896f0d8e02d@nixpkgs.nixlore.dev>
References: <131674@nixpkgs.nixlore.dev> <131674.patch.d896f0d8e02d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131674#discussion_r678209606
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/qtscrcpy/default.nix b/pkgs/misc/qtscrcpy/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    owner = "barry-ran";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-2d7AIUra7Uc/N0Ako8JYo07GUTPNgorxl2hmeDJOGPU=";
> +  };
> +
> +  nativeBuildInputs = [ cmake pkg-config libsForQt5.wrapQtAppsHook copyDesktopItems ];
> +  buildInputs = with libsForQt5.qt5; [ qttools qtx11extras ];

```suggestion
  buildInputs = [ qttools qtx11extras ];
```
