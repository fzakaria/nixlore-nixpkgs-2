From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hikounomizu: init at 0.9.2
Date: Fri, 21 Oct 2022 11:05:22 +0000
Message-ID: <196397.rc1001662110@nixpkgs.nixlore.dev>
In-Reply-To: <196397.patch.0eceb37a6c6f@nixpkgs.nixlore.dev>
References: <196397@nixpkgs.nixlore.dev> <196397.patch.0eceb37a6c6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196397#discussion_r1001662110
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/hikounomizu/default.nix b/pkgs/games/hikounomizu/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    openal
> +    libogg
> +    libvorbis
> +    libGLU
> +  ];
> +
> +  postBuild = ''
> +    make data

```suggestion
    make data -j$NIX_BUILD_CORES
```
or is that sequential?
