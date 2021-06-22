From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] add tonelib-gfx
Date: Tue, 22 Jun 2021 00:16:42 +0000
Message-ID: <127712.rc655788227@nixpkgs.nixlore.dev>
In-Reply-To: <127712.patch.082131efbf8e@nixpkgs.nixlore.dev>
References: <127712@nixpkgs.nixlore.dev> <127712.patch.082131efbf8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127712#discussion_r655788227
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/tonelib-gfx/default.nix b/pkgs/applications/audio/tonelib-gfx/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +      alsaLib
> +      libjack2
> +      harfbuzz
> +      fribidi
> +      pango
> +      freetype
> +    ];
> +  nativeBuildInputs =

```suggestion
  dontUnpack = true;

  buildInputs = [
    dpkg
    gtk3
    glib
    desktop-file-utils
    alsaLib
    libjack2
    harfbuzz
    fribidi
    pango
    freetype
  ];

  nativeBuildInputs =
```
