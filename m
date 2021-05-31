From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] CorsixTH
Date: Mon, 31 May 2021 00:48:53 +0000
Message-ID: <124286.rc642153959@nixpkgs.nixlore.dev>
In-Reply-To: <124286.patch.2b421c0921d9@nixpkgs.nixlore.dev>
References: <124286@nixpkgs.nixlore.dev> <124286.patch.2b421c0921d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124286#discussion_r642153959
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/corsix-th/anim-view.nix b/pkgs/games/corsix-th/anim-view.nix
> @@ -0,0 +1,43 @@
> [...]
> +    ];
> +
> +    postInstall = ''
> +        mkdir -p $out/bin
> +
> +        cp $out/AnimView/AnimView $out/bin/${pname}
> +
> +        rm -rf $out/AnimView

```suggestion
        rm -r $out/AnimView
```
