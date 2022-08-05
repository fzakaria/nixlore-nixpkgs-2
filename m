From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] omini-gtk-theme: init at unstable-2021-03-30
Date: Fri, 05 Aug 2022 17:49:11 +0000
Message-ID: <184020.rc939040291@nixpkgs.nixlore.dev>
In-Reply-To: <184020.patch.7932c883cc0e@nixpkgs.nixlore.dev>
References: <184020@nixpkgs.nixlore.dev> <184020.patch.7932c883cc0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184020#discussion_r939040291
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/omni-gtk-theme/default.nix b/pkgs/data/themes/omni-gtk-theme/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  propagatedUserEnvPkgs = [
> +    gtk-engine-murrine
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/share/themes/${themeName}
> +    cp -a {assets,gnome-shell,gtk-2.0,gtk-3.0,gtk-3.20,index.theme,metacity-1,unity,xfwm4} $out/share/themes/${themeName}

```suggestion

    mkdir -p $out/share/themes/Omni
    cp -a {assets,gnome-shell,gtk-2.0,gtk-3.0,gtk-3.20,index.theme,metacity-1,unity,xfwm4} $out/share/themes/Omni
```
