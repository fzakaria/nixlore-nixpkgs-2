From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mar1d: 0.2.0 -> 0.3.0
Date: Thu, 22 Apr 2021 02:25:49 +0000
Message-ID: <119979.rc618036295@nixpkgs.nixlore.dev>
In-Reply-To: <119979.patch.f0975780a72c@nixpkgs.nixlore.dev>
References: <119979@nixpkgs.nixlore.dev> <119979.patch.f0975780a72c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119979#discussion_r618036295
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mar1d/default.nix b/pkgs/games/mar1d/default.nix
> @@ -1,58 +1,34 @@
> [...]
> -      xlibsWrapper
> -      xinput_calibrator
> -      xorg.libXrandr
> -      xorg.libXi
> -      xorg.xinput
> -      xorg.libXxf86vm
> -    ];
> +  nativeBuildInputs = [ meson ninja pkgconfig ];

```suggestion
  nativeBuildInputs = [ meson ninja pkg-config ];
```
