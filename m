From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Rewrite builder in preparation for 0.99
Date: Wed, 24 Nov 2021 13:19:09 +0000
Message-ID: <136921.rc756065334@nixpkgs.nixlore.dev>
In-Reply-To: <136921.patch.4f5daac94e7e@nixpkgs.nixlore.dev>
References: <136921@nixpkgs.nixlore.dev> <136921.patch.4f5daac94e7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136921#discussion_r756065334
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/factor-lang/factor98.nix b/pkgs/development/compilers/factor-lang/factor98.nix
> @@ -0,0 +1,207 @@
> [...]
> +    openal
> +    libogg
> +    libvorbis
> +    graphviz
> +    zlib
> +  ];
> +
> +  wrapFactorSh = { from, to ? false, runtimeLibs }: ''

```suggestion
  wrapFactorScript = { from, to ? false, runtimeLibs }: ''
```
