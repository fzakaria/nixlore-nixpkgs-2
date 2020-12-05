From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [WIP] Wayfire package.
Date: Sat, 05 Dec 2020 17:52:34 +0000
Message-ID: <105970.rc536831236@nixpkgs.nixlore.dev>
In-Reply-To: <105970.patch.4e4d806d1730@nixpkgs.nixlore.dev>
References: <105970@nixpkgs.nixlore.dev> <105970.patch.4e4d806d1730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105970#discussion_r536831236
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wayfire/wcm.nix b/pkgs/applications/window-managers/wayfire/wcm.nix
> @@ -0,0 +1,36 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "WayfireWM";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-Nrz/Em80+C8uTUf0+Ny/WLcMKFVRKAzXaeIp3m7NsnU=";
> +  };
> +
> +  nativeBuildInputs = [ meson ninja pkgconfig ];

```suggestion
  nativeBuildInputs = [ meson ninja pkg-config ];
```
