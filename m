From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] siril: init at 0.99.6
Date: Fri, 11 Dec 2020 05:48:50 +0000
Message-ID: <103338.rc540706721@nixpkgs.nixlore.dev>
In-Reply-To: <103338.patch.69741a7a483e@nixpkgs.nixlore.dev>
References: <103338@nixpkgs.nixlore.dev> <103338.patch.69741a7a483e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103338#discussion_r540706721
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/siril/default.nix b/pkgs/applications/science/astronomy/siril/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    libconfig libraw libtiff libpng libjpeg libheif ffms ffmpeg
> +  ];
> +
> +  # Necessary because project uses default build dir for flatpaks/snaps
> +  dontUseMesonConfigure = true;
> +
> +  configureScript = ''
> +  ${meson}/bin/meson --buildtype release nixbld .

```suggestion
    ${meson}/bin/meson --buildtype release nixbld .
```
