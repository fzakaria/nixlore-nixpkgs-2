From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] share-preview: init at 0.3.0
Date: Fri, 05 Apr 2024 14:02:25 +0000
Message-ID: <256453.rc1553716267@nixpkgs.nixlore.dev>
In-Reply-To: <256453.patch.c165a1094bfb@nixpkgs.nixlore.dev>
References: <256453@nixpkgs.nixlore.dev> <256453.patch.c165a1094bfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256453#discussion_r1553716267
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/share-preview/package.nix b/pkgs/by-name/sh/share-preview/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    runHook postBuild
> +  '';
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    meson
> +    glib
> +    gtk4

```suggestion
    wrapGAppsHook4
```
