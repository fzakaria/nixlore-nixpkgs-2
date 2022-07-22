From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clipqr: init at 1.0.0
Date: Fri, 22 Jul 2022 09:20:54 +0000
Message-ID: <182222.rc927464588@nixpkgs.nixlore.dev>
In-Reply-To: <182222.patch.4f010615bd29@nixpkgs.nixlore.dev>
References: <182222@nixpkgs.nixlore.dev> <182222.patch.4f010615bd29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182222#discussion_r927464588
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/clipqr/default.nix b/pkgs/applications/misc/clipqr/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    mesa
> +    xorg.libX11
> +    xorg.libXcursor
> +    xorg.libXext
> +    xorg.libXi
> +    xorg.libXinerama
> +    xorg.libXrandr
> +  ];

```suggestion
  buildInputs = [
    libGL
    mesa
    libX11
    libXcursor
    libXext
    libXi
    libXinerama
    libXrandr
  ];
```
It would be preferable if you sort these as well.
