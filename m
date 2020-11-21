From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] domination: init at 1.2.3
Date: Sat, 21 Nov 2020 15:12:20 +0000
Message-ID: <104499.rc528206657@nixpkgs.nixlore.dev>
In-Reply-To: <104499.patch.0667d730bf94@nixpkgs.nixlore.dev>
References: <104499@nixpkgs.nixlore.dev> <104499.patch.0667d730bf94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104499#discussion_r528206657
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/domination/default.nix b/pkgs/games/domination/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +    makeWrapper
> +  ];
> +
> +  buildPhase = "ant";
> +
> +  installPhase = ''
> +    # Remove unnecessary files and launchers (they'd need to be wrapped anyway)
> +    rm -r \

```suggestion
    rm \
```

I don't think directories are removed.
