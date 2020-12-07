From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openrgb: 0.4 -> 0.5
Date: Mon, 07 Dec 2020 18:42:57 +0000
Message-ID: <106264.rc537740182@nixpkgs.nixlore.dev>
In-Reply-To: <106264.patch.ec9bdbccb96f@nixpkgs.nixlore.dev>
References: <106264@nixpkgs.nixlore.dev> <106264.patch.ec9bdbccb96f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106264#discussion_r537740182
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/openrgb/default.nix b/pkgs/applications/misc/openrgb/default.nix
> @@ -1,35 +1,25 @@
> [...]
>      repo = "OpenRGB";
>      rev = "release_${version}";
> -    sha256 = "sha256-tHrRG2Zx7NYqn+WPiRpAlWA/QmxuAYidENanTkC1XVw";
> +    sha256 = "001x2ycfmlb9s21sp91aw5gxizcn6kzm8x7bvkps4b1iq0ap5fzv";
>    };
>  
> -  nativeBuildInputs = [ qmake pkg-config ];
> +  nativeBuildInputs = [ qt5.qmake pkg-config qt5.wrapQtAppsHook ];

```suggestion
  nativeBuildInputs = [ qmake pkg-config ];
```
