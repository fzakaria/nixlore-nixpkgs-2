From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xwayland: 1.20.10 -> 21.1.1
Date: Mon, 29 Mar 2021 15:28:57 +0000
Message-ID: <115552.rc603392695@nixpkgs.nixlore.dev>
In-Reply-To: <115552.patch.c7ddfc0760ee@nixpkgs.nixlore.dev>
References: <115552@nixpkgs.nixlore.dev> <115552.patch.c7ddfc0760ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115552#discussion_r603392695
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/xwayland.nix b/pkgs/servers/x11/xorg/xwayland.nix
> @@ -1,37 +1,31 @@
> [...]
> -  buildInputs = oldAttrs.buildInputs ++ [ egl-wayland ];
> +  name = "xwayland-21.1.0";
> +  src = fetchurl {
> +    url = "https://xorg.freedesktop.org/archive/individual/xserver/xwayland-21.1.0.tar.xz";
> +    sha256 = "sha256-inHD6LlcQ7uRvD16T/kHVFagz+KXch28jUp2zyQdgvs=";
> +  };
> +  patches = [ ];
> +  outputs = [ "out" ];

```suggestion
```
that is the default.
