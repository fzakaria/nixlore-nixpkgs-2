From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwig-studio: fix crash when creating user color palette via importing a JPEG image
Date: Sun, 01 Jan 2023 21:25:11 +0000
Message-ID: <201847.rc1059796460@nixpkgs.nixlore.dev>
In-Reply-To: <201847.patch.8c076b055c1a@nixpkgs.nixlore.dev>
References: <201847@nixpkgs.nixlore.dev> <201847.patch.8c076b055c1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201847#discussion_r1059796460
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix b/pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix
> @@ -24,7 +42,27 @@ stdenv.mkDerivation rec {
> [...]
> +    freetype
> +    gdk-pixbuf
> +    glib
> +    gtk3
> +    libglvnd
> +    libjack2
> +    # libjpeg8 is required for converting jpeg's to colour palettes
> +    libjpeg8

```suggestion
    libjpeg
```
