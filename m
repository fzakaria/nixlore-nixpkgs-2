From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimix-cursors init at 1.0
Date: Mon, 05 Apr 2021 22:23:04 +0000
Message-ID: <107609.rc607368410@nixpkgs.nixlore.dev>
In-Reply-To: <107609.patch.94a94459c4db@nixpkgs.nixlore.dev>
References: <107609@nixpkgs.nixlore.dev> <107609.patch.94a94459c4db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107609#discussion_r607368410
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/vimix-cursors/default.nix b/pkgs/data/icons/vimix-cursors/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    (fetchpatch {
> +      url = "https://github.com/vinceliuice/Vimix-cursors/commit/bcc7a56c2b02ee1a13214e654f97fb7ec2d5b7d9.patch";
> +      sha256 = "1fp4qqy925c2i4zjka23hi506f2f3naq9v5jnnd93fzyzmfyq47h";
> +    })
> +  ];
> +
> +  buildPhase = ''
> +    HOME=$TMP ${bash}/bin/bash ./build.sh

```suggestion
    export HOME=$TMP
    bash ./build.sh
```
