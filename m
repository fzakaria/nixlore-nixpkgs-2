From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] infra-arcana: init at 21.0.1
Date: Fri, 17 Jun 2022 20:25:31 +0000
Message-ID: <178069.rc900481931@nixpkgs.nixlore.dev>
In-Reply-To: <178069.patch.c6f43663056a@nixpkgs.nixlore.dev>
References: <178069@nixpkgs.nixlore.dev> <178069.patch.c6f43663056a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178069#discussion_r900481931
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/infra-arcana/default.nix b/pkgs/games/infra-arcana/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  # glibc 2.34-related fix.
> +  patches = [ ./updateCatch2.patch ];
> +
> +  postInstall = ''
> +    mkdir -p $out/{opt,bin}
> +    cp -r target/ia $out/opt
> +
> +    # IA uses relative paths when looking for assets

```suggestion
    # uses relative paths when looking for assets
```
