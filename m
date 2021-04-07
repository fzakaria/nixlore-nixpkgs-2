From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kitsas: init at 2.3
Date: Wed, 07 Apr 2021 08:35:49 +0000
Message-ID: <115270.rc608453014@nixpkgs.nixlore.dev>
In-Reply-To: <115270.patch.8d75eaf225de@nixpkgs.nixlore.dev>
References: <115270@nixpkgs.nixlore.dev> <115270.patch.8d75eaf225de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115270#discussion_r608453014
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/kitsas/default.nix b/pkgs/applications/office/kitsas/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    rm Makefile
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin $out/share
> +    cp kitsas $out/bin
> +    cp $src/kitsas.png $out/share
> +    cp $src/kitsas.desktop $out/share

```suggestion
    cp $src/kitsas.desktop $out/share/applications
```
