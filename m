From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netmaker: init at 0.17.1
Date: Mon, 26 Dec 2022 21:06:34 +0000
Message-ID: <207802.rc1057344752@nixpkgs.nixlore.dev>
In-Reply-To: <207802.patch.d328e92f3d51@nixpkgs.nixlore.dev>
References: <207802@nixpkgs.nixlore.dev> <207802.patch.d328e92f3d51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207802#discussion_r1057344752
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/netmaker/default.nix b/pkgs/applications/networking/netmaker/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    xorg.libX11
> +    xorg.libXcursor
> +    xorg.libXi
> +    xorg.libXinerama
> +    xorg.libXrandr
> +  ];
> +
> +  nativeBuildInputs = [pkg-config];

```suggestion
  nativeBuildInputs = [ pkg-config ];

  buildInputs = [
    libglvnd
    xorg.libX11
    xorg.libXcursor
    xorg.libXi
    xorg.libXinerama
    xorg.libXrandr
  ];
```
