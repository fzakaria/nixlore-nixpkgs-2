From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oni2: init at 0.5.7
Date: Wed, 01 Sep 2021 08:24:25 +0000
Message-ID: <136101.rc699993450@nixpkgs.nixlore.dev>
In-Reply-To: <136101.patch.0b2d9625c20c@nixpkgs.nixlore.dev>
References: <136101@nixpkgs.nixlore.dev> <136101.patch.0b2d9625c20c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136101#discussion_r699993450
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/oni2/common.nix b/pkgs/applications/editors/oni2/common.nix
> @@ -0,0 +1,265 @@
> [...]
> +      cat DEPS | grep -E '{|}|angle2|dng_sdk|piex|sfntly|zlib|webp' > DEPS-upd
> +      mv DEPS{-upd,}
> +      python tools/git-sync-deps
> +
> +      # Patch esy_skia builder to use nixpkgs ninja, gn tools and icu, expat and libpng libraries.
> +      #cd esy
> +      #patch build.sh ${./esy_skia_use_nixpkgs.patch}
> +

```suggestion
```
