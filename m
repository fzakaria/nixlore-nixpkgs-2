From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rnote: init at 0.3.4
Date: Wed, 16 Feb 2022 11:51:52 +0000
Message-ID: <156699.rc807856667@nixpkgs.nixlore.dev>
In-Reply-To: <156699.patch.fe350bee92ae@nixpkgs.nixlore.dev>
References: <156699@nixpkgs.nixlore.dev> <156699.patch.fe350bee92ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156699#discussion_r807856667
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/rnote/default.nix b/pkgs/applications/graphics/rnote/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    cargo
> +    desktop-file-utils # For update-desktop-database
> +    meson
> +    ninja
> +    pkg-config
> +    python3 # For the postinstall script
> +    rustPlatform.cargoSetupHook
> +    rustc

```suggestion
    rustPlatform.rustc
```
Isn't it supposed to be this?
