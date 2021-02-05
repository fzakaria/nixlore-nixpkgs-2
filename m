From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labwc: init at 2021-01-12
Date: Fri, 05 Feb 2021 21:12:12 +0000
Message-ID: <112075.rc571252803@nixpkgs.nixlore.dev>
In-Reply-To: <112075.patch.d3060cb33f16@nixpkgs.nixlore.dev>
References: <112075@nixpkgs.nixlore.dev> <112075.patch.d3060cb33f16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112075#discussion_r571252803
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/labwc/default.nix b/pkgs/applications/window-managers/labwc/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  ];
> +
> +  mesonFlags = [ "-Dxwayland=enabled" ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/johanmalm/labwc";
> +    description = "Openbox alternative for Wayland";
> +    licenses = with licenses; gpl2Plus;

```suggestion
    license = licenses.gpl2Plus;
```
