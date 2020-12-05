From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [WIP] Wayfire package.
Date: Sat, 05 Dec 2020 17:50:47 +0000
Message-ID: <105970.rc536830920@nixpkgs.nixlore.dev>
In-Reply-To: <105970.patch.bda94152b81e@nixpkgs.nixlore.dev>
References: <105970@nixpkgs.nixlore.dev> <105970.patch.bda94152b81e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105970#discussion_r536830920
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wayfire/default.nix b/pkgs/applications/window-managers/wayfire/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  mesonFlags = [
> +    "-Duse_system_wlroots=disabled"
> +    "-Duse_system_wfconfig=disabled"
> +    "-Dwlroots:logind-provider=systemd"
> +    "-Dwlroots:libseat=disabled"
> +  ];
> +
> +  enableParallelBuilding = true;

```suggestion
```

Set by meson.
