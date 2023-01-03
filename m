From: "dixslyf" <dixslyf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-cursors: unstable-2022-08-23 -> 0.2.0
Date: Tue, 03 Jan 2023 04:31:14 +0000
Message-ID: <207094.rc1060272542@nixpkgs.nixlore.dev>
In-Reply-To: <207094.patch.16efa19a43eb@nixpkgs.nixlore.dev>
References: <207094@nixpkgs.nixlore.dev> <207094.patch.16efa19a43eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207094#discussion_r1060272542
X-GitHub-Login: dixslyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/catppuccin-cursors/default.nix b/pkgs/data/icons/catppuccin-cursors/default.nix
> @@ -60,8 +44,7 @@ stdenvNoCC.mkDerivation {
>          # Convert to kebab case with the first letter of each word capitalized
>          local variant=$(sed 's/\([A-Z]\)/-\1/g' <<< "$output")
>          local variant=''${variant^}
> -
> -        cp -r dist/Catppuccin-"$variant"-Cursors "$iconsDir"
> +        unzip cursors/Catppuccin-"$variant"-Cursors.zip -d "$iconsDir"

```suggestion

        unzip cursors/Catppuccin-"$variant"-Cursors.zip -d "$iconsDir"
```
