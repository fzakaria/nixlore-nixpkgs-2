From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: fix GPU acceleration for X
Date: Fri, 18 Aug 2023 02:59:02 +0000
Message-ID: <249853.rc1297934424@nixpkgs.nixlore.dev>
In-Reply-To: <249853.patch.1da5d6070c61@nixpkgs.nixlore.dev>
References: <249853@nixpkgs.nixlore.dev> <249853.patch.1da5d6070c61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249853#discussion_r1297934424
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
> @@ -122,12 +119,12 @@ let
> [...]
>          --prefix PATH : ${glib.bin}/bin
> -        --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libglvnd ]}
>          --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
>          --add-flags ${lib.escapeShellArg commandLineArgs}
>        )
>      '';
>  
> +

```suggestion
```
