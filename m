From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] jellyfin-mpv-shim: 1.7.1 -> 1.10.1, enable desktop mode
Date: Wed, 10 Mar 2021 19:19:27 +0000
Message-ID: <115767.rc591802386@nixpkgs.nixlore.dev>
In-Reply-To: <115767.patch.c9bde8e5f747@nixpkgs.nixlore.dev>
References: <115767@nixpkgs.nixlore.dev> <115767.patch.c9bde8e5f747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115767#discussion_r591802386
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/jellyfin-mpv-shim/default.nix b/pkgs/applications/video/jellyfin-mpv-shim/default.nix
> @@ -1,25 +1,64 @@
> [...]
> +    # desktop dependencies
> +    flask
> +    pyqtwebengine
> +    werkzeug
> +  ];
> +
> +  nativeBuildInputs = [
> +    pyqtwebengine.wrapQtAppsHook

```suggestion
    qt5.wrapQtAppsHook
```
