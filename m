From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nwg-look: init at v0.2.4
Date: Sat, 05 Aug 2023 01:46:07 +0000
Message-ID: <247157.rc1284939769@nixpkgs.nixlore.dev>
In-Reply-To: <247157.patch.9bf511d4e377@nixpkgs.nixlore.dev>
References: <247157@nixpkgs.nixlore.dev> <247157.patch.9bf511d4e377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247157#discussion_r1284939769
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nwg-look/default.nix b/pkgs/applications/misc/nwg-look/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  ldflags = [ "-s" "-w" ];
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    glib

```suggestion
    cairo
    glib
    gtk3
    libX11.dev
    xcur2png
    zlib
```
