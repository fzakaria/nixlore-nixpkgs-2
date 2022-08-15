From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fixes for cross-compilation
Date: Mon, 15 Aug 2022 12:53:52 +0000
Message-ID: <186564.rc945694029@nixpkgs.nixlore.dev>
In-Reply-To: <186564.patch.8344f3e888ce@nixpkgs.nixlore.dev>
References: <186564@nixpkgs.nixlore.dev> <186564.patch.8344f3e888ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186564#discussion_r945694029
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/cdemu/analyzer.nix b/pkgs/applications/emulators/cdemu/analyzer.nix
> @@ -6,11 +6,11 @@ let pkg = import ./base.nix {
>    pkgSha256 = "00906lky0z1m0bdqnjmzxgcb19dzvljhddhh42lixyr53sjp94cc";
>  };
>  in callPackage pkg {
> -  buildInputs = [ glib gtk3 libxml2 gnuplot libmirage makeWrapper
> +  buildInputs = [ glib gtk3 libxml2 gnuplot libmirage
>                    gnome.adwaita-icon-theme gdk-pixbuf librsvg intltool
>                    python3Packages.python python3Packages.pygobject3 python3Packages.matplotlib ];

```suggestion
    gnome.adwaita-icon-theme gdk-pixbuf librsvg intltool
    python3Packages.python python3Packages.pygobject3 python3Packages.matplotlib
  ];
```
