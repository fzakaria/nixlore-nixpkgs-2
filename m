From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] new packages
Date: Sat, 27 Nov 2021 18:44:48 +0000
Message-ID: <147621.rc757809130@nixpkgs.nixlore.dev>
In-Reply-To: <147621.patch.9440449acbf3@nixpkgs.nixlore.dev>
References: <147621@nixpkgs.nixlore.dev> <147621.patch.9440449acbf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147621#discussion_r757809130
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/aaphoto/default.nix b/pkgs/tools/graphics/aaphoto/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    jasper
> +    libpng
> +    libjpeg
> +    zlib
> +  ];
> +
> +  postInstall = ''
> +    install -Dm644 NEWS README REMARKS TODO -t ${placeholder "out"}/share/doc/${pname}

```suggestion
    install -Dm644 NEWS README REMARKS TODO -t $out/share/doc/${pname}
```
