From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dask-yarn: init at 0.9
Date: Wed, 23 Mar 2022 03:22:17 +0000
Message-ID: <165226.rc832812075@nixpkgs.nixlore.dev>
In-Reply-To: <165226.patch.66e625348e85@nixpkgs.nixlore.dev>
References: <165226@nixpkgs.nixlore.dev> <165226.patch.66e625348e85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165226#discussion_r832812075
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skein/default.nix b/pkgs/development/python-modules/skein/default.nix
> @@ -2,39 +2,51 @@
> [...]
>  
>    preBuild = ''
>      # Ensure skein.jar exists skips the maven build in setup.py
>      mkdir -p skein/java
>      ln -s ${skeinJar} skein/java/skein.jar
>    '';
>  
> +  patchPhase = ''

```suggestion
  postPatch = ''
```
