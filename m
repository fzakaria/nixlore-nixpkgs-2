From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oni2: init at 0.5.7
Date: Wed, 01 Sep 2021 08:23:15 +0000
Message-ID: <136101.rc699992568@nixpkgs.nixlore.dev>
In-Reply-To: <136101.patch.0b2d9625c20c@nixpkgs.nixlore.dev>
References: <136101@nixpkgs.nixlore.dev> <136101.patch.0b2d9625c20c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136101#discussion_r699992568
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/oni2/common.nix b/pkgs/applications/editors/oni2/common.nix
> @@ -0,0 +1,265 @@
> [...]
> +    patches = [
> +      # Patch esy_skia builder to use nixpkgs ninja, gn tools and icu, expat and libpng libraries.
> +      ./esy_skia_use_nixpkgs.patch
> +    ];
> +
> +    unpackPhase = ''
> +      cp ${source}/release.json ./
> +      cp ${source}/package.json ./

```suggestion
      cp ${source}/{release,package}.json ./
```
