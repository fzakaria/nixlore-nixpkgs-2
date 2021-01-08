From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnomeExtensions.unite-shell: init at 44
Date: Fri, 08 Jan 2021 08:23:06 +0000
Message-ID: <108714.rc553802545@nixpkgs.nixlore.dev>
In-Reply-To: <108714.patch.2c9a72d98eb9@nixpkgs.nixlore.dev>
References: <108714@nixpkgs.nixlore.dev> <108714.patch.2c9a72d98eb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108714#discussion_r553802545
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/unite-shell/default.nix b/pkgs/desktops/gnome-3/extensions/unite-shell/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    runHook preBuild
> +    glib-compile-schemas --strict --targetdir=${uuid}/schemas/ ${uuid}/schemas
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    ${coreutils}/bin/mkdir -p $out/share/gnome-shell/extensions

```suggestion
    mkdir -p $out/share/gnome-shell/extensions
```
