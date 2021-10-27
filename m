From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] threema-desktop: init at 1.0.3
Date: Wed, 27 Oct 2021 18:37:56 +0000
Message-ID: <143194.rc737746212@nixpkgs.nixlore.dev>
In-Reply-To: <143194.patch.566265f6e67f@nixpkgs.nixlore.dev>
References: <143194@nixpkgs.nixlore.dev> <143194.patch.566265f6e67f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143194#discussion_r737746212
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/threema-desktop/default.nix b/pkgs/applications/networking/instant-messengers/threema-desktop/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    dpkg --fsys-tarfile $src | tar --extract
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    # This will cause confusion, not needed
> +    rm -rf ./usr/bin

```suggestion
    # This will cause confusion, not needed
    rm -r usr/bin
```
