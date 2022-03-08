From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hdrmerge: init at unstable-2020-11-12
Date: Tue, 08 Mar 2022 17:15:17 +0000
Message-ID: <157087.rc821888519@nixpkgs.nixlore.dev>
In-Reply-To: <157087.patch.614a2926b273@nixpkgs.nixlore.dev>
References: <157087@nixpkgs.nixlore.dev> <157087.patch.614a2926b273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157087#discussion_r821888519
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/hdrmerge/default.nix b/pkgs/applications/graphics/hdrmerge/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +      terminal = false;
> +    })
> +  ];
> +
> +  postInstallPhase = ''
> +      # Make a desktop item
> +      mkdir -p $out/share/icons/ $out/share/applications/
> +      cp ../data/images/logo.png $out/share/icons/hdrmerge.png

```suggestion
    # Make a desktop item
    mkdir -p $out/share/icons/ $out/share/applications/
    cp ../data/images/logo.png $out/share/icons/hdrmerge.png
```
