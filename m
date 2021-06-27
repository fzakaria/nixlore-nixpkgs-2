From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Godot 4.0 Package
Date: Sun, 27 Jun 2021 16:44:40 +0000
Message-ID: <128279.rc659347395@nixpkgs.nixlore.dev>
In-Reply-To: <128279.patch.ee97051a4dc3@nixpkgs.nixlore.dev>
References: <128279@nixpkgs.nixlore.dev> <128279.patch.ee97051a4dc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128279#discussion_r659347395
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot4/export-templates.nix b/pkgs/development/tools/godot4/export-templates.nix
> @@ -0,0 +1,17 @@
> [...]
> +    # The godot export command expects the export templates at
> +    # .../share/godot/templates/3.2.3.stable with 3.2.3 being the godot version.
> +    mkdir -p "$out/share/godot/templates/${oldAttrs.version}.stable"
> +    cp bin/godot.x11.opt.64 $out/share/godot/templates/${oldAttrs.version}.stable/linux_x11_64_release
> +  '';
> +  outputs = [ "out" ];
> +  meta.description =
> +    "Free and Open Source 2D and 3D game engine (export templates)";

```suggestion
  meta.description = "Free and Open Source 2D and 3D game engine (export templates)";
```
