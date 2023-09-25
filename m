From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydrus: 520 -> 544, init python3Packages.pillow-heif
Date: Mon, 25 Sep 2023 13:54:13 +0000
Message-ID: <243364.rc1335925636@nixpkgs.nixlore.dev>
In-Reply-To: <243364.patch.c8730c80d7eb@nixpkgs.nixlore.dev>
References: <243364@nixpkgs.nixlore.dev> <243364.patch.c8730c80d7eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243364#discussion_r1335925636
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/hydrus/default.nix b/pkgs/applications/graphics/hydrus/default.nix
> @@ -12,16 +12,18 @@
> [...]
>      owner = "hydrusnetwork";
>      repo = "hydrus";
>      rev = "refs/tags/v${version}";
> -    hash = "sha256-y8KfPe3cBBq/iPCG7hNXrZDkOSNi+qSir6rO/65SHkI=";
> +    hash = "sha256-e3VvkdJAQx5heKDJ1Ms6XpXrXWdzv48f8yu0DHfPy1A=";
>    };
>  
> +  patches = [ ./0001-inform-nixpkgs.patch ];

```suggestion
  # nixpkgs-specific, no need to upstream
  patches = [ ./0001-inform-nixpkgs.patch ];
```
