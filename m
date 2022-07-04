From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] video-trimmer: init at 0.7.1
Date: Mon, 04 Jul 2022 18:06:14 +0000
Message-ID: <179817.rc913186990@nixpkgs.nixlore.dev>
In-Reply-To: <179817.patch.a9bb87ab34b4@nixpkgs.nixlore.dev>
References: <179817@nixpkgs.nixlore.dev> <179817.patch.a9bb87ab34b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179817#discussion_r913186990
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/video-trimmer/default.nix b/pkgs/applications/video/video-trimmer/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +  nativeBuildInputs = [
> +    meson
> +    ninja
> +    pkg-config
> +    blueprint-compiler
> +    wrapGAppsHook4
> +    appstream-glib
> +    desktop-file-utils

```suggestion
   # For postinstall script
    python3
    desktop-file-utils
    gtk3
    glib
```
