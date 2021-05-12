From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Adoption of some packages from worldofpeace
Date: Wed, 12 May 2021 16:52:26 +0000
Message-ID: <122712.rc631224487@nixpkgs.nixlore.dev>
In-Reply-To: <122712.patch.8352b700e9ef@nixpkgs.nixlore.dev>
References: <122712@nixpkgs.nixlore.dev> <122712.patch.8352b700e9ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122712#discussion_r631224487
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/notejot/default.nix b/pkgs/applications/misc/notejot/default.nix
> @@ -20,31 +35,30 @@ stdenv.mkDerivation rec {
> [...]
>      pantheon.elementary-icon-theme
>      pantheon.granite
>    ];
>  
>    postPatch = ''
> -    patchShebangs meson/post_install.py
> +    patchShebangs build-aux/post_install.py
> +    chmod +x build-aux/post_install.py

```suggestion
    chmod +x build-aux/post_install.py
    patchShebangs build-aux/post_install.py
```
