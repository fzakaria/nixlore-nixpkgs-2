From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [WIP] Wayfire package.
Date: Sat, 05 Dec 2020 17:51:55 +0000
Message-ID: <105970.rc536831115@nixpkgs.nixlore.dev>
In-Reply-To: <105970.patch.4e4d806d1730@nixpkgs.nixlore.dev>
References: <105970@nixpkgs.nixlore.dev> <105970.patch.4e4d806d1730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105970#discussion_r536831115
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wayfire/shell.nix b/pkgs/applications/window-managers/wayfire/shell.nix
> @@ -0,0 +1,44 @@
> [...]
> +    owner = "WayfireWM";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-Ci66TOTyWZZ14VPJz3pvi+mI9EtCPMveDm5NS97l+Y4=";
> +    fetchSubmodules = true;
> +  };
> +
> +  nativeBuildInputs = [ meson ninja pkgconfig ];

```suggestion
  nativeBuildInputs = [ meson ninja pkg-config ];
```
