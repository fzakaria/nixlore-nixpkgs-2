From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darling: init at unstable-2023-05-02
Date: Sun, 23 Apr 2023 23:34:05 +0000
Message-ID: <227765.rc1174671294@nixpkgs.nixlore.dev>
In-Reply-To: <227765.patch.29bca808c170@nixpkgs.nixlore.dev>
References: <227765@nixpkgs.nixlore.dev> <227765.patch.29bca808c170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227765#discussion_r1174671294
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/darling/default.nix b/pkgs/applications/emulators/darling/default.nix
> @@ -0,0 +1,213 @@
> [...]
> +    libpng
> +    libtiff
> +    giflib
> +    xorg.libX11
> +    xorg.libXext
> +    xorg.libXrandr
> +    xorg.libXcursor
> +    xorg.libxkbfile

```suggestion
    libX11
    libXext
    libXrandr
    libXcursor
    libxkbfile
```

xorg was deprecated a short time ago.
