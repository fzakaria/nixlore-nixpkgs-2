From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] siglo: init at 0.9.9
Date: Thu, 21 Jul 2022 22:04:11 +0000
Message-ID: <182337.rc927138009@nixpkgs.nixlore.dev>
In-Reply-To: <182337.patch.f7f2e41dd177@nixpkgs.nixlore.dev>
References: <182337@nixpkgs.nixlore.dev> <182337.patch.f7f2e41dd177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182337#discussion_r927138009
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/siglo/default.nix b/pkgs/applications/misc/siglo/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  };
> +
> +  patches = [
> +    ./siglo-no-user-install.patch
> +  ];
> +
> +  postPatch = ''
> +    chmod +x build-aux/meson/postinstall.py # patchShebangs requires executable file

```suggestion
    chmod +x build-aux/meson/postinstall.py # patchShebangs requires an executable file
```
