From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xemu: init at 0.7.84
Date: Thu, 16 Feb 2023 01:08:39 +0000
Message-ID: <216528.rc1107903661@nixpkgs.nixlore.dev>
In-Reply-To: <216528.patch.379bb7c2afe2@nixpkgs.nixlore.dev>
References: <216528@nixpkgs.nixlore.dev> <216528.patch.379bb7c2afe2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216528#discussion_r1107903661
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/xemu/default.nix b/pkgs/applications/emulators/xemu/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +    rev = "v${version}";
> +    fetchSubmodules = true;
> +    hash = "sha256-pEXjwoQKbMmVNYCnh5nqP7k0acYOAp8SqxYZwPzVwDY=";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config python3 python3.pkgs.pyyaml ninja which meson perl wrapGAppsHook ];
> +
> +  buildInputs = [ glib gtk3 openssl mesa libepoxy libdrm libpcap libsamplerate SDL2 libGLU SDL2_image gettext vte ];

```suggestion
  buildInputs = [ 
    glib 
    gtk3 
    openssl 
    mesa 
    libepoxy 
    libdrm 
    libpcap 
    libsamplerate 
    SDL2 
    libGLU 
    SDL2_image 
    gettext 
    vte 
  ];
```
