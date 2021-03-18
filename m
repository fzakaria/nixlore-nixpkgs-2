From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] losslesscut-bin: init at 3.33.1
Date: Thu, 18 Mar 2021 20:11:51 +0000
Message-ID: <108512.rc597209533@nixpkgs.nixlore.dev>
In-Reply-To: <108512@nixpkgs.nixlore.dev>
References: <108512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108512#discussion_r597209533
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/lossless-cut-bin/dmg.nix b/pkgs/applications/video/lossless-cut-bin/dmg.nix
> @@ -0,0 +1,31 @@
> [...]
> +  sourceRoot = nameApp;
> +
> +  installPhase = ''
> +    mkdir -p $out/Applications/${nameApp}
> +    cp -R . $out/Applications/${nameApp}
> +  '';
> +
> +  meta.platforms = with lib.platforms; darwin;

```suggestion
  meta.platforms = lib.platforms.darwin;
```
